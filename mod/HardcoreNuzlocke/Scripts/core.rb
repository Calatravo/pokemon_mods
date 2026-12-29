# encoding: UTF-8

module PZHardcoreNuzlocke
  class << self
    attr_accessor :installed
  end

  def self.log(message)
    File.open(File.join(PZ_HARDCORE_NUZLOCKE_ROOT, "nuzlocke.log"), "ab") do |file|
      file.write("[#{Time.now.strftime('%Y-%m-%d %H:%M:%S')}] #{message}\n")
    end
  rescue Exception
  end

  def self.log_exception(label, error)
    trace = error.backtrace ? error.backtrace.join("\n") : "Sin traza"
    log("#{label}: #{error.class}: #{error.message}\n#{trace}")
  end

  def self.safe_ui(label)
    log("UI OPEN: #{label}")
    result = yield
    log("UI CLOSE: #{label}")
    result
  rescue Exception => error
    log_exception("UI ERROR [#{label}]", error)
    begin
      Kernel.pbMessage(t(:safe_ui_error, label))
    rescue Exception
    end
    false
  end

  def self.item_description(item)
    item_id = item
    if item_id.is_a?(String) || item_id.is_a?(Symbol)
      item_id = getID(PBItems, item_id)
    end
    return "" if !item_id || item_id.to_i <= 0
    fallback = random_tm_item_description(item_id)
    return fallback if fallback
    item_description_message(MessageTypes::ItemDescriptions, item_id).to_s
  rescue Exception => error
    log("item description lookup error: #{error.class}: #{error.message}")
    ""
  end

  def self.item_description_message(message_type, *arguments)
    return Kernel.send(:pzn_hardcore_original_get_message, message_type, *arguments) if
      Kernel.respond_to?(:pzn_hardcore_original_get_message, true)
    return Object.send(:pzn_hardcore_original_get_message_from_object, message_type, *arguments) if
      Object.respond_to?(:pzn_hardcore_original_get_message_from_object, true)
    return Kernel.pbGetMessage(message_type, *arguments) if Kernel.respond_to?(:pbGetMessage, true)
    ""
  rescue Exception
    ""
  end

  def self.tm_move_for_item(item)
    item_id = item
    if item_id.is_a?(String) || item_id.is_a?(Symbol)
      item_id = getID(PBItems, item_id)
    end
    return nil if !item_id || item_id.to_i <= 0
    return nil if !Kernel.respond_to?(:pbIsTechnicalMachine?, true)
    return nil if !Kernel.send(:pbIsTechnicalMachine?, item_id)
    move = nil
    if defined?($PokemonGlobal) && $PokemonGlobal && $PokemonGlobal.respond_to?(:tm_moves) &&
       $PokemonGlobal.tm_moves.is_a?(Hash) && $PokemonGlobal.tm_moves[item_id]
      move = $PokemonGlobal.tm_moves[item_id]
    elsif defined?($ItemData) && $ItemData && $ItemData[item_id]
      item_data = $ItemData[item_id]
      move = item_data[ITEMMACHINE] if item_data.is_a?(Array)
    end
    return nil if !move
    move = getID(PBMoves, move) if move.is_a?(String) || move.is_a?(Symbol)
    move = move.to_i
    return nil if move <= 0
    move
  end

  def self.event_item_id(item)
    return nil if !item
    value = item
    if value.is_a?(String) || value.is_a?(Symbol)
      value = getID(PBItems, value)
    end
    value = value.to_i
    return nil if value <= 0
    value
  end

  def self.olivier_polvo_explosivo_items
    return @olivier_polvo_explosivo_items if @olivier_polvo_explosivo_items
    items = []
    if defined?(PBItems)
      items << getID(PBItems, :POLVOBRILLANTE) if PBItems.const_defined?(:POLVOBRILLANTE)
      items << getID(PBItems, :BRASACANDENTE) if PBItems.const_defined?(:BRASACANDENTE)
    end
    @olivier_polvo_explosivo_items = items.uniq
  end

  def self.progress_blocking_event_items
    return @progress_blocking_event_items if @progress_blocking_event_items
    items = []
    if defined?(PBItems)
      PBItems.constants.each do |const_name|
        name = const_name.to_s
        next if !name.start_with?("LLAVE") && !name.start_with?("TICKET") && !name.start_with?("MONEDA")
        items << getID(PBItems, const_name) if getID(PBItems, const_name)
      end
      items << getID(PBItems, :POKEFLUTE) if PBItems.const_defined?(:POKEFLUTE)
      items << getID(PBItems, :AURORATICKET) if PBItems.const_defined?(:AURORATICKET)
      # These quest objects are key items in ES 2.18, but ordinary crafting
      # items in EN 2.13 / FR 2.12. Preserve their one-off deliveries explicitly.
      # Do not import UNRANDOMIZABLE_ITEMS: it also excludes ordinary materials,
      # berries and equipment that should remain eligible for randomization.
      [:HERRAMIENTAS, :BATERIAVOLCANION, :EMBRIONM, :GENMISTERIOSO].each do |name|
        items << getID(PBItems, name) if PBItems.const_defined?(name)
      end
    end
    @progress_blocking_event_items = items.uniq
  end

  def self.preserve_progress_blocking_event_item?(item)
    item_id = event_item_id(item)
    return false if !item_id
    return true if preserve_olivier_polvo_explosivo_item?(item_id)
    return true if progress_blocking_event_items.include?(item_id)
    return false if !defined?($ItemData) || !$ItemData
    data = $ItemData[item_id]
    return false if !data.is_a?(Array)
    pocket = data[ITEMPOCKET]
    type = data[ITEMTYPE]
    return true if defined?(ITEMPOCKET) && pocket && pocket == 8
    return true if defined?(ITEMTYPE) && type && type == 6
    false
  rescue Exception => error
    log_exception("progress blocking event item check failed", error)
    false
  end

  def self.preserve_olivier_polvo_explosivo_item?(item)
    item_id = event_item_id(item)
    return false if !item_id
    olivier_polvo_explosivo_items.include?(item_id)
  end

  def self.random_event_item(item)
    original_id = event_item_id(item)
    return nil if !original_id
    begin
      randomized = RandomizedChallenge.determine_random_item(original_id)
      randomized_id = event_item_id(randomized)
      return randomized_id if randomized_id
    rescue Exception => error
      log_exception("Randomized event item failed", error)
      return original_id
    end
    original_id
  end

  def self.random_tm_item_description(item)
    move_id = tm_move_for_item(item)
    return nil if !move_id
    description = item_description_message(MessageTypes::MoveDescriptions, move_id).to_s
    return nil if description.strip.empty?
    description
  end

  def self.show_received_item_description(item)
    description = item_description(item)
    return false if description.strip == ""
    Kernel.pbMessage(description)
    true
  rescue Exception => error
    log_exception("item description display error", error)
    false
  end

  def self.consume_received_item_for_description
    return nil if !@received_item_for_description || @received_item_for_description.empty?
    entry = @received_item_for_description.pop
    return nil if !entry
    return entry[:actual] if entry.is_a?(Hash) && entry[:actual]
    if entry.is_a?(Hash)
      entry[:expected]
    else
      entry
    end
  end

  def self.track_received_item_for_description(item)
    @received_item_for_description ||= []
    @received_item_for_description << { :expected => item, :actual => nil }
    begin
      yield
    ensure
      @received_item_for_description.pop if !@received_item_for_description.empty?
    end
  end

  def self.record_received_item_for_description(item)
    return if !@received_item_for_description || @received_item_for_description.empty?
    entry = @received_item_for_description[-1]
    if entry.is_a?(Hash)
      entry[:actual] = item
    else
      @received_item_for_description[-1] = { :expected => entry, :actual => item }
    end
  end

  def self.default_state
    {
      :version                => Config::VERSION,
      :activated              => false,
      :failed                 => false,
      :locked                 => false,
      :rules                  => Config::DEFAULT_RULES.clone,
      :zones                  => {},
      :caught_species         => [],
      :deaths                 => [],
      :stats                  => {:captures=>0, :misses=>0, :shiny_extras=>0, :gifts=>0, :statics=>0},
      :cemetery_box           => nil,
      :pending_cemetery       => false,
      :pending_notice         => nil,
      :first_run_setup_done   => false,
      :pending_first_setup    => false,
      :random                 => default_random_state,
      :novice                 => {},
      :tm_recovery            => nil,
      :started_at             => nil,
      :failed_at              => nil,
      :story_repairs          => [],
      :manual_reactivations   => []
    }
  end

  def self.default_random_state
    {
      :enabled=>false,
      :locked=>false,
      :progressive=>true,
      :moves=>true,
      :evolutions=>false,
      :evo_similar_bst=>true,
      :tm_compat=>true,
      :types=>false,
      :items=>true,
      :event_items=>false,
      :held_items=>true,
      :trainer_rewards=>false,
      :original_trainers=>false,
      :semi_random=>false,
      :ability_mode=>:FULL_RANDOM_ABS,
      :generations=>[1, 2, 3, 4, 5, 6, 7, 8, 9]
    }
  end

  def self.state
    return nil if !defined?($PokemonGlobal) || !$PokemonGlobal
    current = $PokemonGlobal.pzn_hardcore_state
    if !current.is_a?(Hash)
      current = default_state
      if $PokemonGlobal.respond_to?(:nuzlocke) && $PokemonGlobal.nuzlocke
        current[:activated] = true
        current[:locked] = true
        current[:started_at] = Time.now.to_i
      end
      $PokemonGlobal.pzn_hardcore_state = current
    end
    migrate_state!(current)
    current
  end

  def self.migrate_state!(value)
    template = default_state
    template.each do |key, default_value|
      value[key] = default_value.is_a?(Hash) ? default_value.clone : default_value if !value.has_key?(key)
    end
    Config::DEFAULT_RULES.each do |key, default_value|
      value[:rules][key] = default_value if !value[:rules].has_key?(key)
    end
    random_template = default_random_state
    value[:random] = random_template.clone if !value[:random].is_a?(Hash)
    random_template.each do |key, default_value|
      value[:random][key] = default_value.is_a?(Array) ? default_value.clone : default_value if !value[:random].has_key?(key)
    end
    value[:version] = Config::VERSION
    value
  end

  def self.activated?
    current = state
    current && current[:activated]
  end

  def self.active?
    current = state
    enabled = current && current[:activated] && !current[:failed]
    set_base_nuzlocke(true) if enabled
    enabled
  end

  def self.set_base_nuzlocke(value)
    return if !defined?($PokemonGlobal) || !$PokemonGlobal
    $PokemonGlobal.instance_variable_set(:@nuzlocke, !!value)
  end

  def self.rule?(key)
    current = state
    return false if !current
    !!current[:rules][key]
  end

  def self.activate!
    current = state
    return false if !current || current[:activated]
    return false if !defined?($Trainer) || !$Trainer
    current[:activated] = true
    current[:locked] = true
    current[:failed] = false
    current[:started_at] = Time.now.to_i
    Config::FORCED_RULES.each { |key| current[:rules][key] = true }
    set_base_nuzlocke(true)
    $PokemonSystem.battlestyle = 1 if defined?($PokemonSystem) && $PokemonSystem && rule?(:set_style)
    seed_owned_species!
    enforce_party_level_cap!
    log("Challenge activated")
    true
  end

  def self.fail_run!
    current = state
    return if !current || current[:failed]
    current[:failed] = true
    current[:failed_at] = Time.now.to_i
    current[:failure_context] = {
      :map_id=>current_map_id,
      :event_id=>(current_item_event.id rescue nil)
    }
    current[:pending_notice] = t(:run_failed_notice)
    set_base_nuzlocke(false)
    log("Challenge failed")
  end

  def self.current_map_id
    return $game_map.map_id if defined?($game_map) && $game_map
    0
  end

  def self.map_name(map_id)
    if defined?($data_mapinfos) && $data_mapinfos && $data_mapinfos[map_id]
      return $data_mapinfos[map_id].name.to_s
    end
    t(:map_fallback, map_id)
  rescue Exception
    t(:map_fallback, map_id)
  end

  def self.area_index
    @area_index ||= begin
      index = {}
      Config::AREAS.each do |key, data|
        localized_name = language == :es ? data[0] : map_name(data[1][0])
        localized_name = data[0] if !localized_name || localized_name == ""
        data[1].each { |map_id| index[map_id] = [key.to_s, localized_name] }
      end
      index
    end
  end

  def self.parent_area(map_id)
    checked = {}
    cursor = map_id
    20.times do
      return area_index[cursor] if area_index[cursor]
      break if checked[cursor]
      checked[cursor] = true
      break if !defined?($data_mapinfos) || !$data_mapinfos || !$data_mapinfos[cursor]
      parent_id = $data_mapinfos[cursor].parent_id rescue 0
      break if !parent_id || parent_id <= 0 || parent_id == cursor
      cursor = parent_id
    end
    nil
  end

  def self.encounter_method(encounter_type)
    return ["land", t(:method_ground)] if encounter_type.nil?
    pairs = []
    if defined?(EncounterTypes)
      pairs << [EncounterTypes::Water, "water", t(:method_surf)] if EncounterTypes.const_defined?(:Water)
      pairs << [EncounterTypes::OldRod, "fishing", t(:method_fishing)] if EncounterTypes.const_defined?(:OldRod)
      pairs << [EncounterTypes::GoodRod, "fishing", t(:method_fishing)] if EncounterTypes.const_defined?(:GoodRod)
      pairs << [EncounterTypes::SuperRod, "fishing", t(:method_fishing)] if EncounterTypes.const_defined?(:SuperRod)
    end
    pairs.each { |entry| return [entry[1], entry[2]] if encounter_type == entry[0] }
    ["land", t(:method_ground)]
  rescue Exception
    ["land", t(:method_ground)]
  end

  def self.area_for(map_id=nil, encounter_type=nil)
    map_id = current_map_id if !map_id
    base = nil
    if rule?(:subzones)
      base = ["map_#{map_id}", map_name(map_id)]
    else
      base = parent_area(map_id)
      base = ["map_#{map_id}", map_name(map_id)] if !base
    end
    method = encounter_method(encounter_type)
    if rule?(:shared_methods)
      {:key=>base[0], :name=>base[1], :map_id=>map_id, :method=>method[1]}
    else
      {:key=>"#{base[0]}__#{method[0]}", :name=>"#{base[1]} (#{method[1]})", :map_id=>map_id, :method=>method[1]}
    end
  end

  def self.zone_record(area, create=false)
    current = state
    return nil if !current
    record = current[:zones][area[:key]]
    if !record && create
      record = {:name=>area[:name], :status=>:available, :map_id=>area[:map_id], :method=>area[:method]}
      current[:zones][area[:key]] = record
    end
    record
  end

  def self.zone_status(area)
    record = zone_record(area, false)
    record ? record[:status] : :available
  end

  def self.current_level_cap
    cap = Config::LEVEL_CAPS[0][1]
    return cap if !defined?($game_switches) || !$game_switches
    Config::LEVEL_CAPS.each do |entry|
      switch_id = entry[0]
      cap = entry[1] if switch_id && $game_switches[switch_id]
    end
    cap
  rescue Exception
    100
  end

  def self.maximum_exp_for(pokemon)
    cap = current_level_cap
    return nil if cap >= 100
    PBExperience.pbGetStartExperience(cap + 1, pokemon.growthrate) - 1
  rescue Exception
    nil
  end

  def self.enforce_party_level_cap!
    return if !active? || !rule?(:level_caps) || !defined?($Trainer) || !$Trainer
    $Trainer.party.each do |pokemon|
      next if !pokemon || (pokemon.isEgg? rescue false)
      maximum = maximum_exp_for(pokemon)
      pokemon.exp = maximum if maximum && pokemon.exp > maximum
      pokemon.calcStats rescue nil
      pokemon.hp = pokemon.totalhp if pokemon.hp > pokemon.totalhp
    end
  end

  def self.each_owned_pokemon
    return if !defined?($Trainer) || !$Trainer
    $Trainer.party.each { |pokemon| yield pokemon if pokemon }
    if defined?($PokemonStorage) && $PokemonStorage
      for box in 0...$PokemonStorage.maxBoxes
        for slot in 0...$PokemonStorage.maxPokemon(box)
          pokemon = $PokemonStorage[box, slot]
          yield pokemon if pokemon
        end
      end
    end
  end

  def self.seed_owned_species!
    current = state
    return if !current
    each_owned_pokemon do |pokemon|
      species = pokemon.species rescue nil
      current[:caught_species] << species if species && !current[:caught_species].include?(species)
    end
  end

  def self.species_id(value)
    return value.species if value.respond_to?(:species)
    return getID(PBSpecies, value) if value.is_a?(String) || value.is_a?(Symbol)
    value.is_a?(Integer) ? value : nil
  rescue Exception
    nil
  end

  def self.species_name(species)
    PBSpecies.getName(species)
  rescue Exception
    species.to_s
  end

  def self.shiny?(pokemon)
    pokemon && pokemon.respond_to?(:isShiny?) && pokemon.isShiny?
  rescue Exception
    false
  end

  def self.baby_species(species)
    pbGetBabySpecies(species)
  rescue Exception
    species
  end

  def self.duplicate_reason(pokemon_or_species)
    return nil if !active?
    seed_owned_species!
    species = species_id(pokemon_or_species)
    return nil if !species
    caught = state[:caught_species]
    if rule?(:species_clause) && caught.include?(species)
      return t(:duplicate_species)
    end
    if rule?(:dupes_clause)
      baby = baby_species(species)
      caught.each do |owned_species|
        return t(:duplicate_line) if baby_species(owned_species) == baby
      end
    end
    nil
  end

  def self.remember_capture(pokemon_or_species)
    current = state
    species = species_id(pokemon_or_species)
    return if !current || !species
    current[:caught_species] << species if !current[:caught_species].include?(species)
  end

  def self.status_label(status)
    return t(:status_available) if status == :available
    return t(:status_encountered) if status == :encountered
    return t(:status_caught) if status == :caught
    return t(:status_missed) if status == :missed
    status.to_s.upcase
  end
end
