
import '../models/branch_model.dart';

class BranchServices {
  static Future<List<BranchModel>> cargarSucursales() async {
    // Simular retardo de red
    await Future.delayed(const Duration(milliseconds: 300));

    // Datos quemados temporales
    return [
      BranchModel(branch: '*', description: 'TODOS', warehouseMaster: ''),
      BranchModel(branch: 'MA', description: 'MATRIZ', warehouseMaster: '1'),
      BranchModel(branch: 'SQ', description: 'QUITO', warehouseMaster: '2'),
      BranchModel(branch: 'SA', description: 'AMBATO', warehouseMaster: '2'),
      BranchModel(branch: 'SM', description: 'MANTA', warehouseMaster: '4'),
      BranchModel(branch: 'MC', description: 'MACHALA', warehouseMaster: '5'),
    ];
  }
}