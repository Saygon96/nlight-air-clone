import { Controller, Get, Post, Param } from '@nestjs/common';

@Controller('devices')
export class DevicesController {
  @Get()
  getDevices() {
    return [{ id: "lamp01", state: "off" }];
  }

  @Post(':id/on')
  turnOn(@Param('id') id: string) {
    return { id, state: "on" };
  }
}
