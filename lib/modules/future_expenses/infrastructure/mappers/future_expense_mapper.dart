import 'package:accounting_app/modules/future_expenses/domain/entities/future_expense.dart';
import 'package:accounting_app/modules/shared/config/models/expense_model.dart';

class FutureExpenseMapper {
  static List<FutureExpense> futureExpensesToEntity(
          List<ExpenseModel> expenses) =>
      List<FutureExpense>.from(expenses.map(
        (exp) => FutureExpense(
          id: exp.id,
          concept: exp.concept,
          amount: exp.amount,
        ),
      ));

  static FutureExpense futureExpenseToEntity(ExpenseModel expenses) =>
      FutureExpense(
        id: expenses.id,
        concept: expenses.concept,
        amount: expenses.amount,
      );
}
