bestFitFun <- function() {
  
  repeat {
    cat("\nMENU\n1. Best Fit\n2. Quit\n")
    choice <- as.integer(readline("Enter your choice: "))
    
    
    if (choice == 2) {
      cat("Exiting program...\n")
      break
    }
    
    if (choice == 1) {
      
      # FILE INPUT (NO DIRECTORY LIST)
      repeat {
        fileName <- readline("Please enter the name of the file to open: ")
        if (file.exists(fileName)) break
        cat("File not found. Try again.\n")
      }
      
      suppressMessages(library(readxl))
      rocket_data <<- read_excel(fileName)
      print(rocket_data)
      
      # Extract columns
      t <- rocket_data[[1]]
      d <- rocket_data[[2]]
      
      # Power Model
      ln_t <- log(t)
      ln_d <- log(d)
      power_fit <- lm(ln_d ~ ln_t)
      #Extract coeff
      a_power <- exp(power_fit$coefficients[1])
      b_power <- power_fit$coefficients[2]
      d_pred_power <- a_power * t^b_power
      sr_power <- sum((d - d_pred_power)^2)
      
      # Exponential Model
      exp_fit <- lm(ln_d ~ t)
      a_exp <- exp(exp_fit$coefficients[1])
      b_exp <- exp(exp_fit$coefficients[2])
      d_pred_exp <- a_exp * exp(b_exp * t)
      sr_exp <- sum((d - d_pred_exp)^2)
      
      # Show results
      cat("\n--- POWER MODEL (d = a*t^b) ---\n")
      cat("a =", a_power, "\n")
      cat("b =", b_power, "\n")
      cat("Sr =", sr_power, "\n\n")
      
      cat("--- EXPONENTIAL MODEL (d = a*e^(bt)) ---\n")
      cat("a =", a_exp, "\n")
      cat("b =", b_exp, "\n")
      cat("Sr =", sr_exp, "\n\n")
      
      if (sr_power < sr_exp) {
        bestModel <- "power"
        cat("Best Fit Model: POWER MODEL\n")
      } else {
        bestModel <- "exponential"
        cat("Best Fit Model: EXPONENTIAL MODEL\n")
      }
      
      # SECOND MENU
      repeat {
        cat("\n1. Extrapolation\n2. Back\n")
        c2 <- as.integer(readline("Enter your choice: "))
        
        if (c2 == 2) break
        
        if (c2 == 1) {
          x <- as.numeric(readline("Enter the time to extrapolate to: "))
          
          if (bestModel == "power") {
            y <- a_power * x^b_power
          } else {
            y <- a_exp * exp(b_exp * x)
          }
          
          cat("Extrapolated distance =", y, "\n")
        }
      }
      
      # Plot + Save PDF
      pdf("best_fit.pdf")
      plot(t, d, main="Rocket Distance vs Time\nBest Fit Curve",
           xlab="Time-sec", ylab="Distance-meter", pch=19)
      
      curve_data <- seq(min(t), max(t), length.out=300)
      
      if (bestModel == "power") {
        lines(curve_data, a_power * curve_data^b_power, col="red", lwd=2)
      } else {
        lines(curve_data, a_exp * exp(b_exp * curve_data), col="blue", lwd=2)
      }
      
      dev.off()
      cat("\nPlot saved as best_fit.pdf\n")
      
    } else {
      cat("Invalid choice, try again.\n")
    }
  }
}
