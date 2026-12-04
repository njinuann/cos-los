class SimulationRequest {
  String customerNo;
  String productId;
  double? loanAmount;
  String interestRate;
  String? repayFrequencyValue;
  String? repayFrequencyCode;
  String? termValue;
  String? termCode;

  SimulationRequest({required this.customerNo, required this.productId,required this.loanAmount, required this.interestRate,required this.repayFrequencyValue,required this.repayFrequencyCode, required this.termValue ,required this.termCode});

  Map<String, dynamic> toJson() {
    return {
      "customerNo":customerNo,
      "productId":productId,
      "loanAmount":loanAmount,
      "interestRate":interestRate,
      "repayFrequencyValue":repayFrequencyValue,
      "repayFrequencyCode":repayFrequencyCode,
      "termValue":termValue,
      "termCode": termCode
    };
  }

  @override
  String toString() {
    return 'SimulationRequest{customerNo: $customerNo, productId: $productId, loanAmount: $loanAmount, interestRate: $interestRate, repayFrequencyValue: $repayFrequencyValue, repayFrequencyCode: $repayFrequencyCode, termValue: $termValue, termCode: $termCode}';
  }
}

