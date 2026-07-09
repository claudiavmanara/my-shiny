library(shiny)

# create a simple shiny app with a select box and a text output
# create ui
ui = fluidPage(
  fluidRow(column(8,
                  selectInput(inputId = "mySelection",
                              label = h3("Select box"),
                              choices = list("Choice 1" = 1, "Choice 2" = 2, "Choice 3" = 3),
                              selected = 1)),
           column(4,
                  actionButton("go", "GO!"))),
  
  fluidRow(verbatimTextOutput(
    outputId = "myOutput"
  )))

# create server
server <- function(input, output) {
  mysel = eventReactive(input$go, {
    paste(paste("This is my choce"), input$mySelection)
  })
  output$myOutput = renderText({
    mysel()
  })
}

# put together ui and server to create a shiny app
shinyApp(ui, server)
