//
//  CurrencyConverterViewModel.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation



class CurrencyConverterViewModel {
    let currencyFetcher: CurrencyFetcher?
    let currentCurrency = CurrentBudget.currentBudget?.currencyString ?? ""
    //lazy var currencyTag = Currency.from(string: currentCurrency)
    
    init () async{
        let currencyTag = Currency.from(string: currentCurrency)
        currencyFetcher = CurrencyFetcher(ratingFrom: currencyTag?.currentCorrency ?? "")
        try? await currencyFetcher?.fetchRates()
    }
    
    func convertCurrency(to: String){
        print("converting ",to)
        //print("The current currency is ", Currency.from(string: self.currentCurrency))
        //currencyFetcher?.fetchRates()
        let rating = currencyFetcher?.currencyRates[Currency.from(string: to) ?? .Dollar] ?? 1
        print("Rating is ", rating)
        CurrentBudget.currentBudget?.monthlyIncome = CurrentBudget.currentBudget!.monthlyIncome * rating
        CurrentBudget.currentBudget?.fixedMonthlyExpenses = CurrentBudget.currentBudget!.fixedMonthlyExpenses * rating
        CurrentBudget.currentBudget?.currencyString = to
        CurrentBudget.currentBudget?.expensesList.forEach { expense in
            expense.amount = expense.amount * rating
        }
        
        //CurrencyFetcher(ratingFrom: CurrentBudget.currentBudget?.currencyString ?? "")
    }
}

