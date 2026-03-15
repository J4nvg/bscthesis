# # from pgmpy.factors.discrete import DiscreteFactor
# # #
# # # dist = DiscreteFactor(
# # #     variables=["X"],
# # #     cardinality=[3],
# # #     values=[.45,.30,.25],
# # #     state_names={'X':['1','2','3']}
# # # )
# # #
# # # print(dist)
# #
# #
# #
# # jointDist = DiscreteFactor(
# #     variables=["X","Y"],
# #     cardinality=[3,2],
# #     values=[.25,.20,.20,.10,.15,.10],
# #     state_names={'X':['1','2','3'], "Y":['0','1']},
# # )
# #
# #
# # print(jointDist)
# #
# # print(jointDist.marginalize(variables=["Y"],inplace=False))
# # print(jointDist.marginalize(variables=["X"],inplace=False))
# from pgmpy.factors.discrete import TabularCPD
#
# PYgivenX = TabularCPD(
#     variable='Y',
#     variable_card=2,
#     values=[
#         # Row 0: P(Y=0 | X=1), P(Y=0 | X=2), P(Y=0 | X=3)
#         [0.25 / 0.45, 0.20 / 0.30, 0.15 / 0.25],
#
#         # Row 1: P(Y=1 | X=1), P(Y=1 | X=2), P(Y=1 | X=3)
#         [0.20 / 0.45, 0.10 / 0.30, 0.10 / 0.25]
#     ],
#     evidence=['X'],
#     evidence_card=[3],
#     state_names={
#         'X': ['1', '2', '3'],
#         'Y': ['0', '1'],
#     }
# )
#
#
# print(PYgivenX)
#


# Test block



































