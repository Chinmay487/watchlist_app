# Flutter Watchlist App

A Flutter-based watchlist application that simulates real-time stock price updates and allows users to reorder and manage stocks.


## Features

### Drag and Drop Reordering
- Reorder stocks within a watchlist
- Implemented using BLoC events and state updates

### Real-Time Price Simulation
- Prices update periodically using a stream
- Tick-based movement to simulate realistic market behavior

### Multiple Watchlists
- Supports multiple watchlists
- Each watchlist maintains its own set of stocks

### Delete Stocks
- Remove stocks from a watchlist using BLoC event



## Architecture
The project follows a clean architecture:
UI -> BLoC -> Repository (Repository + Entity) -> Datasource (Datasource + model)


### BLoC

#### WatchlistBloc
- Responsible for showing live price updates on watchlist screen
- Events
    - WatchlistAction => Called when watchlist screen is opened
- States
    - InitialState => Initial State of BLoC 
    - LoadingState => When data is loading from repository
    - SuccessState => Successfully fetch data from repository
    - FailureState => Got some exception or failed to fetch data

#### EditWatchlistBloc
- Responsible for handling edit title, watchlist re-ordering and deleting element from watchlist
- Events
    - GetWatchlistDataAction => Get selected watchlist data
    - UpdateWatchListAction => When user presses on save watchlist button this will update watchlist data and navigate back    
    - UpdateLocalDataAction => Locally re-ordering watchlist before calling method from repository to update at datasource
    - DeleteItemAction => Delete specific item from watchlist
- States
    - InitialState => Initial State emitted from BLoC
    - LoadingState => when calling method from repository and waiting for result
    - SuccessState => after successfully fetching data from repository
    - FailureState => Got some exception or failed to fetch data from respository
    - UpdateSuccess => Watchlist data updated successfully, and navigates user back to watchlist screen


### Repository
- Acts as an abstraction layer between BLoC and data source
- Provides structured data to the application

### Datasource
- Contains mock JSON data
- Simulates real-time updates using streams

### Entity
- Defines the structure of stock and watchlist data
- Used across the application


## Price Simulation Logic
- Prices are updated using tick-based increments
- Each update randomly applies:
  - +tick
  - -tick
  - no change
- Difference and percentage are recalculated based on previous closing price


## Project Structure

### Modules
- Each folder inside represents a feature/screen in app
- each screen/feature has its own datasource, domain and presentation layers
- datasource layer is responsible to dealing with actual data from api/mock data
- repository is responsible for getting actual data from datasource, convert that data to entity and giving result to presentation layer (i.e. BLoC)
- In presentation layer we have screen, widgets, Bloc, State and Actions

### Shared
- Contains classes and methods that are shared across multiple modules

### Utils
- Contains hardcoded mock data
- Routes for navigation to be used with navigator
- string.dart contains all the strings used in application at one place


## Notes
- Using mock data for this demo
- mock data is hardcoded in lib/utils/hardcoded_data.dart file
- you can add as many watchlist you want in mock data and tabs with respective titles will be displayed on watchlist screen
- Make sure to give unique IDs to each data in hardcoded data to functaionality to work properly