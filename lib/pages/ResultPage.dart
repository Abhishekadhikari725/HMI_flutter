import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final Map<String, dynamic> result;

  ResultPage({required this.result});

  @override
  Widget build(BuildContext context) {
    final message = result['message'] as String;
    final tableData = result['table_data'] as Map<String, dynamic>;
    // final columns = List<String>.from(tableData['columns']);
    final columns = [
      "Date",
      "Motor Type",
      "Serial No .",
      "Temperatures",
      "Insulation Resistance",
      "Heater Resistance N",
      "Heater Resistance D",
      "Rotation Direction",
      "Encoder Direction",
      "Encoder Offset Angle",
      "Id Flux Linkage pu",
      "Id rs Resistance SI",
      "Id ld Inductance SI",
      "Id lq Inductance SI",
      "Id ltd Inductance SI",
      "Id ltq Inductance SI",
      "Side(d) Vertical Horizontal Axial Displacement rms",
      "Side(d) Vertical Horizontal Axial Velocity rms",
      "Side(d) Vertical Horizontal Axial Accelaration rms",
      "Side(n) Vertical Horizontal Axial Displacement rms",
      "Side(n) Vertical Horizontal Axial Velocity rms",
      "Side(n) Vertical Horizontal Axial Accelaration rms",
      "Side(d) Vertical Horizontal Axial Displacement ptp",
      "Side(d) Vertical Horizontal Axial Velocity ptp",
      "Side(d) Vertical Horizontal Axial Accelaration ptp",
      "Side(n) Vertical Horizontal Axial Displacement ptp",
      "Side(n) Vertical Horizontal Axial Velocity ptp",
      "Side(n) Vertical Horizontal Axial Accelaration ptp",
      "Maximum Noise",
      "Bearing Temperatures",
      "Maximum Torque",
      "Pressure Test Passed"
    ];
    // print(columns);
    final row = List<dynamic>.from(
        tableData['rows']); // Assuming rows contain a single row
    final units = [
      "",
      "", // `motor_type`
      "", // `serial_number`
      "°C", // `motor_temperatures`
      "Ω", // `insulation_resistance`
      "Ω", // `heater_resistance_n_side`
      "Ω", // `heater_resistance_d_side`
      "", // `rotation_direction_correct`
      "", // `encoder_direction_correct`
      "rad", // `encoder_offset_angle`
      "", // `id_flux_linkage_pu`
      "Ω", // `id_rs_resistance_si`
      "H", // `id_ld_inductance_si`
      "H", // `id_lq_inductance_si`
      "H", // `id_ltd_inductance_si`
      "H", // `id_ltq_inductance_si`
      "m", // `d_side_vertical_horizontal_axial_displacement_rms`
      "m/s", // `d_side_vertical_horizontal_axial_velocity_rms`
      "m/s²", // `d_side_vertical_horizontal_axial_acceleration_rms`
      "m", // `n_side_vertical_horizontal_axial_displacement_rms`
      "m/s", // `n_side_vertical_horizontal_axial_velocity_rms`
      "m/s²", // `n_side_vertical_horizontal_axial_acceleration_rms`
      "m", // `d_side_vertical_horizontal_axial_displacement_ptp`
      "m/s", // `d_side_vertical_horizontal_axial_velocity_ptp`
      "m/s²", // `d_side_vertical_horizontal_axial_acceleration_ptp`
      "m", // `n_side_vertical_horizontal_axial_displacement_ptp`
      "m/s", // `n_side_vertical_horizontal_axial_velocity_ptp`
      "m/s²", // `n_side_vertical_horizontal_axial_acceleration_ptp`
      "dB", // `maximum_noise`
      "°C", // `bearing_temperatures`
      "N·m", // `maximum_torque`
      "" // `pressure_test_passed`
    ];
    print(units);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 160, 240, 162),
        title: Text('Result'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Padding(
                    padding: EdgeInsets.only(left: 30),
                    child: Text(
                      'Fields',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 40),
                    child: SizedBox(
                      height: 25,
                      child: VerticalDivider(
                        width: 2,
                        thickness: 1.5,
                        color: Color.fromARGB(255, 138, 133, 131),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 55),
                    child: Text(
                      'EoL Test Data',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                  color: Color.fromARGB(71, 221, 194, 255),
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  border: Border.all(
                      color: const Color.fromARGB(255, 202, 202, 202))),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Container(
                      height: MediaQuery.of(context).size.height - 172,
                      child: ListView.builder(
                        itemCount: row.length,
                        itemBuilder: (context, index) {
                          if (index >= columns.length) {
                            return Container(); // Prevent out of range errors
                          }
                          return Column(
                            children: [
                              Container(
                                margin: EdgeInsets.symmetric(
                                    vertical: 10.0, horizontal: 5.0),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width /
                                                  3.8,
                                              child: Text(
                                                '${columns[index]}: ',
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold),
                                                maxLines: 7,
                                                overflow: TextOverflow.ellipsis,
                                                softWrap: true,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width /
                                                      3,
                                                  child: Text(
                                                    row[index].toString() +
                                                        units[index].toString(),
                                                    style: TextStyle(
                                                        color:
                                                            Colors.grey[700]),
                                                    maxLines: 7,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    softWrap: true,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Divider(
                                thickness: 1,
                                color: Color.fromARGB(242, 205, 211, 255),
                              )
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
