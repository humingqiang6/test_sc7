import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http';

import { HttpDataService } from './http-data.service';

@NgModule({
  declarations: [],
  imports: [
    BrowserModule,
    HttpClientModule  // Required for HttpClient to work
  ],
  providers: [
    HttpDataService
  ],
  bootstrap: []
})
export class AppModule { }