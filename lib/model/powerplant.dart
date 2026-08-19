class Powerplant {
  final int id;
  final String name;
  final String description;
  final String powerplantImage;

  Powerplant(this.id, 
      {required this.name, 
      required this.description, 
      required this.powerplantImage});
}

List <Powerplant> powerplantlist = [

  Powerplant(1, 
      name: 'Biomass Power Plant', 
      description: 
          'A biomass power plant generates electricity by burning or converting organic materials such as agricultural residues, wood waste, and other plant-based materials into heat. The heat produces steam that drives a turbine and generator to produce electricity. The resulting heat is commonly used to produce high-pressure steam in a boiler. The steam expands through a steam turbine, which drives an electrical generator. Depending on the technology, biomass can also be converted through processes such as gasification or anaerobic digestion to produce combustible gases or biogas for power generation. Typical energy conversion: Biomass fuel → Combustion/conversion → Heat → Steam → Turbine → Generator → Electricity', 
      powerplantImage: 'asset/images/01Biomass.png'),

  Powerplant(2,
      name: 'Solar Power Plant',
      description: 
          'A solar photovoltaic (PV) power plant converts sunlight directly into electricity using solar panels. The DC electricity produced by the PV modules is converted into AC electricity through inverters before being delivered to the electrical grid. Large solar PV plants typically include PV modules, mounting structures or trackers, DC cabling, combiner boxes, inverters, transformers, medium-voltage collection systems, a substation, protection systems, SCADA/monitoring systems, and transmission facilities. Typical energy conversion: Sunlight → PV modules → DC electricity → Inverter → AC electricity → Transformer → Grid',
      powerplantImage: 'asset/images/03Solar.png'),
      
];

