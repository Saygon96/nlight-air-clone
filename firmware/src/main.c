#include "ble_mesh.h"
#include "light_model.h"

void app_main(void) {
    // Inicializa BLE Mesh
    init_ble_mesh();
    // Inicializa modelo de iluminación
    init_light_model();
    while (1) {
        vTaskDelay(1000 / portTICK_PERIOD_MS);
    }
}
