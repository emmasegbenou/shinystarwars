
library(shiny)
library(dplyr)
library(ggplot2)

ui <- fluidPage(

    
    titlePanel("Shiny star wars"),
    h1("Star wars Characters"),

 
    sidebarLayout(
        sidebarPanel(
            sliderInput(inputId = "taille",
                        label = "Height of characters:",
                        min = 0,
                        max = 250,
                        value = 30)
        ),

        
        mainPanel(
           plotOutput(outputId = "StarWarsPlot")
        )
    )
)

# Define server logic required to draw a histogram
server <- function(input, output) {

    output$StarWarsPlot <- renderPlot({

        starwars |> 
          filter(height > input$taille) |>
          ggplot(aes(x = height)) +
          geom_histogram(
            binwidth = 10, 
            fill = "darkgray", 
            color = "white"
          )
    })
}

# Run the application 
shinyApp(ui = ui, server = server)
