#include <stdio.h>
#include <stdlib.h>
#include <xenos/xenos.h>
#include <console/console.h>

void mainInit() {
    xenos_init();
    console_init();
    kmem_init();
    usb_init();
    usb_do_poll();
}

int main() {
    mainInit();
    printf("SA-MP Xenon: Hello from the Cloud!\n");
    while(1) { }
    return 0;
}
