import 'package:accounting_app/modules/expenses/domain/entities/expense.dart';
import 'package:accounting_app/modules/shared/config/models/expense_model.dart';

class ExpenseMapper {
  static List<Expense> expensesToEntity(List<ExpenseModel> expenses) =>
      List<Expense>.from(expenses.map((exp) => Expense(
            id: exp.id,
            concept: exp.concept,
            amount: exp.amount,
            numberFortnight: exp.numberFortnight,
            isFixed: exp.isFixed ?? false,
          )));

  static Expense expenseToEntity(ExpenseModel expense) => Expense(
        id: expense.id,
        concept: expense.concept,
        amount: expense.amount,
        numberFortnight: expense.numberFortnight,
        isFixed: expense.isFixed ?? false,
      );
}
