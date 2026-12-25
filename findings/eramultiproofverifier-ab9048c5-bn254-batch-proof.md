---
id: eramultiproofverifier-ab9048c5-bn254-batch-proof
format: 2
title: "ZKsync Era's batches rest on a forgeable proof if four Safe keys fall"
status: confirmed
severity: MEDIUM
justification: "A forged proof moves nothing until four forged Safe keys switch off the second proof; ZKsync can remove this path."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  name: "EraMultiProofVerifier"
  project: zksync
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 77969378
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Remove the BN254 proof from Era's verifier through governance, and move the Safe's owners to post-quantum accounts."
evidence_level: executed
checks:
- id: "era-verifier"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getVerifier()(address)"
  is: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  says: "ZKsync Era's contract checks its batches with this verifier"
  for: [what, notes, evidence-1]
- id: "boojum"
  call: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  fn: "BOOJUM_VERIFIER()(address)"
  is: "0xfd04b4a61ad6fb5778a370ae39f6150017fb6533"
  says: "the FFLONK verifier is fixed in the code"
  for: [what, notes, evidence-1]
- id: "airbender"
  call: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  fn: "AIRBENDER_VERIFIER()(address)"
  is: "0x82dbeaaa3812a37120662ec8ad9249566e62fa4b"
  says: "the Airbender verifier is fixed in the code"
  for: [what, notes, evidence-1]
- id: "both-required"
  call: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  fn: "requiredProofSystems(uint8)(uint8)"
  args: [0]
  is: 3
  says: "with nothing switched off, a batch needs both proofs"
  for: [what, notes, evidence-1]
- id: "none-off"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "disabledProofSystems()((bool,bool))"
  is: [false, false]
  says: "neither proof is switched off at the block"
  for: [what, notes, evidence-1]
- id: "one-left"
  call: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  fn: "requiredProofSystems(uint8)(uint8)"
  args: [2]
  is: 1
  says: "with the Airbender proof switched off, the FFLONK proof alone is enough"
  for: [what, notes, evidence-2, justification]
- id: "ask-chain"
  source: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  file: "contracts/state-transition/verifiers/EraMultiProofVerifier.sol"
  line: 67
  has: "DisabledProofSystems memory disabled = IGetters(msg.sender).disabledProofSystems();"
  says: "the verifier asks the calling chain which proofs it has switched off"
  for: [notes, evidence-2]
- id: "fflonk-call"
  source: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  file: "contracts/state-transition/verifiers/EraMultiProofVerifier.sol"
  line: 73
  has: "if (!BOOJUM_VERIFIER.verify(_publicInputs[0:1], _proof[1:1 + BOOJUM_FFLONK_PROOF_LENGTH])) {"
  says: "the FFLONK proof is checked here"
  for: [notes, evidence-1]
- id: "airbender-call"
  source: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  file: "contracts/state-transition/verifiers/EraMultiProofVerifier.sol"
  line: 82
  has: "!AIRBENDER_VERIFIER.isVerified(airbenderPublicInput)"
  says: "the Airbender proof must have been recorded as verified"
  for: [notes, evidence-1]
- id: "pairing"
  source: "0xfd04b4a61ad6fb5778a370ae39f6150017fb6533"
  file: "contracts/state-transition/verifiers/EraVerifierFflonk.sol"
  line: 1576
  has: "let success := staticcall(gas(), 8, 0x80, mul(12, 0x20), 0x80, 0x20)"
  says: "the FFLONK check ends in the BN254 pairing precompile"
  for: [what, notes, evidence-1]
- id: "whir"
  call: "0x82dbeaaa3812a37120662ec8ad9249566e62fa4b"
  fn: "GKR_WHIR_VERIFIER()(address)"
  is: "0xf1c0b250f1a2618d26944193f53cf424176fc9a6"
  says: "the Airbender proofs are checked by GkrWhirVerifier"
  for: [notes]
- id: "setter"
  source: "0x824395c2973754f3c40c0f5184fb97a576271848"
  file: "contracts/state-transition/chain-deps/facets/Admin.sol"
  lines: [198, 201]
  has: "function setProofSystemStatus( ProofSystem _proofSystem, bool _enabled ) external onlyAdmin"
  says: "only the chain admin switches a proof system on or off"
  for: [notes, evidence-2, what]
- id: "safe-switches"
  call: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  data: "0x69340beb000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000032400084c286cf3e17e7b677ea9583e60a000324000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044f4560a660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  is: "0x"
  says: "called by the Safe, Era's admin contract switches the Airbender proof off"
  for: [what, notes, evidence-2, justification]
- id: "other-refused"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  data: "0xf4560a6600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot switch it off"
  for: [notes]
- id: "admin"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getAdmin()(address)"
  is: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  says: "Era's admin is this contract"
  for: [notes, evidence-2]
- id: "admin-owner"
  call: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  fn: "owner()(address)"
  is: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  says: "a Safe owns that admin contract"
  for: [notes, evidence-2, action]
- id: "safe-threshold"
  call: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe acts on four signatures"
  for: [what, notes, evidence-2, justification]
- id: "safe-owners"
  call: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  fn: "getOwners()(address[])"
  is: ["0xee7d66b84175cc423900595d1807a0371d66de46", "0x3f0009d00cc78979d00eb635490f23e8d6acc481", "0xc9a814a4dfe108a4d2b0c01abb4c196ed7fb3d83", "0x3068415e0f857a5eed03302a1f7e44f67468d2bc", "0xfadb20191ab38362c50f52909817b74214ca79ae", "0xaf0b2b58289857e9a6cf91fd30410ddcad9d9b28", "0x7408a268e5e6e8f08917c5b71015f4b9044970c7"]
  says: "the Safe has seven owners"
  for: [notes, evidence-2]
- id: "prove"
  source: "0xb30393241484f503d1f052ccfc5f61f69bcd901c"
  file: "contracts/state-transition/chain-deps/facets/Executor.sol"
  line: 310
  has: "bool successVerifyProof = s.verifier.verify(proofPublicInput, _proof);"
  says: "a batch counts as proven once this verifier accepts it"
  for: [notes]
- id: "validator"
  source: "0xb30393241484f503d1f052ccfc5f61f69bcd901c"
  file: "contracts/state-transition/chain-deps/facets/Executor.sol"
  line: 241
  has: ") external nonReentrant onlyValidatorOrPriorityMode onlySettlementLayer {"
  says: "only a validator submits proofs, unless the chain is in priority mode"
  for: [what, notes]
- id: "false-batch-pays"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000004a0000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea820000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014400000000000000000000000000000000000000000000000000000000000f42410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000787f39fb0ee28acd8ba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea820000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014400000000000000000000000000000000000000000000000000000000000f42420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000787f39fb0ee28acd8b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006407859b3b000000000000000000000000000000000000000000000000000000000000014405e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609000000000000000000000000000000000000000000000787f39fb0ee28acd8ba00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000787f39fb0ee28acd8b9"
  override: {"0x5ce9257755391d1509cd4ec1899d3f88a57bb4ad": {"code": "0x5f3560e01c632f67101d1460175760015f5260205ff3005b6101005ff3"}}
  says: "with a false message accepted, all of Era's recorded ETH is paid; one wei more is refused"
  for: [notes, what, evidence-3]
- id: "real-batch-refused"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000260000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea820000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014400000000000000000000000000000000000000000000000000000000000f42420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000787f39fb0ee28acd8b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000048e23ac1a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "against the real batches the same withdrawal is refused"
  for: [notes]
- id: "era-eth"
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [324, "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"]
  is: 35564430774447750568121
  says: "the vault's tracker records 35,564.43 ETH for Era"
  for: [evidence-3, notes, whose, what]
- id: "era-usdc"
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [324, "0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83"]
  is: 19491127727014
  says: "the vault's tracker records 19,491,127.73 USDC for Era"
  for: [evidence-3, notes, whose]
- id: "era-usdt"
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [324, "0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd"]
  is: 1997093836434
  says: "the vault's tracker records 1,997,093.84 USDT for Era"
  for: [evidence-3, notes, whose]
- id: "ctm"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getChainTypeManager()(address)"
  is: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  says: "Era's manager contract, which pushes upgrades that can set a new verifier"
  for: [justification, action, notes]
- id: "ctm-owner"
  call: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  fn: "owner()(address)"
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: "ZKsync's governance contract owns that manager"
  for: [justification, action, notes]
- id: "whir-no-staticcall"
  bytecode: "0xf1c0b250f1a2618d26944193f53cf424176fc9a6"
  has: "5afa"
  absent: true
  says: "GkrWhirVerifier's code has no GAS STATICCALL pair, the form a precompile call takes"
  for: [notes]
- id: "whir-one-call"
  source: "0xf1c0b250f1a2618d26944193f53cf424176fc9a6"
  file: "src/GkrWhirVerifier.sol"
  line: 2754
  has: "IVerificationRegistry(verificationRegistry).markVerified(publicInput, auxInput);"
  says: "after its checks, GkrWhirVerifier records the proven input in its registry"
  for: [notes]
- id: "whir-setup-hash"
  source: "0xf1c0b250f1a2618d26944193f53cf424176fc9a6"
  file: "src/GkrWhirVerifier.sol"
  line: 2706
  has: "if iszero(eq(extcodehash(setup), runtimeHash)) { revert(0, 0) }"
  says: "the setup it copies from a data contract must match a fixed hash"
  for: [notes]
- id: "only-whir-records"
  source: "0x82dbeaaa3812a37120662ec8ad9249566e62fa4b"
  file: "contracts/state-transition/verifiers/EraAirbenderV3Verifier.sol"
  lines: [113, 115]
  has: "if (msg.sender != GKR_WHIR_VERIFIER) { revert Unauthorized(msg.sender); }"
  says: "only GkrWhirVerifier records an Airbender proof as verified"
  for: [notes]
- id: "not-both-off"
  source: "0x824395c2973754f3c40c0f5184fb97a576271848"
  file: "contracts/state-transition/chain-deps/facets/Admin.sol"
  lines: [209, 212]
  has: "if (supported & ~newDisabledProofSystems == 0) { revert InvalidDisabledProofSystemsMask(newDisabledProofSystems); }"
  says: "the admin cannot switch off both proofs"
  for: [notes]
- id: "admin-only-owner"
  source: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  file: "contracts/governance/ChainAdmin.sol"
  line: 52
  has: "function multicall(Call[] calldata _calls, bool _requireSuccess) external payable onlyOwner {"
  says: "Era's admin contract forwards calls only for its owner, the Safe"
  for: [notes]
- id: "safe-no-modules"
  call: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has no module that could act without its owners' signatures"
  for: [notes]
- id: "safe-owner-1"
  code: "0xee7d66b84175cc423900595d1807a0371d66de46"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "safe-owner-2"
  code: "0x3f0009d00cc78979d00eb635490f23e8d6acc481"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "safe-owner-3"
  code: "0xc9a814a4dfe108a4d2b0c01abb4c196ed7fb3d83"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "safe-owner-4"
  code: "0x3068415e0f857a5eed03302a1f7e44f67468d2bc"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "safe-owner-5"
  code: "0xfadb20191ab38362c50f52909817b74214ca79ae"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "safe-owner-6"
  code: "0xaf0b2b58289857e9a6cf91fd30410ddcad9d9b28"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "safe-owner-7"
  code: "0x7408a268e5e6e8f08917c5b71015f4b9044970c7"
  is: empty
  says: "this Safe owner is a plain key account"
  for: [notes]
- id: "ctm-cut"
  source: "0xe642b64ac222503573ffbebfbd7bb7f072c99ef7"
  file: "contracts/state-transition/ChainTypeManagerBase.sol"
  line: 528
  has: "function executeUpgrade(uint256 _chainId, Diamond.DiamondCutData calldata _diamondCut) external onlyOwner {"
  says: "the manager's owner can cut a chain's contract directly, which can replace its verifier"
  for: [notes, action, justification]
- id: "ctm-cut-owner"
  call: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  data: "0xe34a329a0000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  is: "0x"
  says: "from ZKsync's governance contract, an empty cut of Era's contract passes"
  for: [notes, action]
- id: "ctm-cut-other"
  call: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  data: "0xe34a329a0000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Ownable: caller is not the owner"
  says: "from another account the same cut is refused"
  for: [notes]
- id: "old-232"
  call: "0xc29d04a93f893700015138e3e334eb828dac3cef"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 232 still uses the older verifier"
  for: [notes]
- id: "old-325"
  call: "0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 325 still uses the older verifier"
  for: [notes]
- id: "old-388"
  call: "0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 388 still uses the older verifier"
  for: [notes]
- id: "old-2741"
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 2741 still uses the older verifier"
  for: [notes]
- id: "old-50104"
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 50104 still uses the older verifier"
  for: [notes]
- id: "author"
  source: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  file: "contracts/state-transition/verifiers/EraMultiProofVerifier.sol"
  line: 28
  has: "/// @author Matter Labs"
  says: "the verified source names Matter Labs, the ZKsync team"
  for: [project, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ad97-df86-7520-b915-48933525bbae, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both proofs required at the block (requiredProofSystems 3, none off); GkrWhirVerifier has no precompile call; setter only via the 4-of-7 Safe; governance cut route and payout read"
  claims: "507b151cff1f5dcb6f6d9fff8027c99acbd266835bdc825b01c47058bd16e070"
related: [l1nativetokenvault-bed1eb54-snark-proof-release, dualverifier-5d5d33b1-bn254-batch-proof]
---

## What happens

ZKsync Era needs two proofs per batch: one over the BN254 curve, one hash-based. A quantum attacker forges the first, and with four forged keys of Era's admin Safe switches off the second. A validator's key then proves a false batch, which withdraws Era's $78 million from the shared vault.

## Evidence

- [This verifier](https://etherscan.io/address/0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8#code) wants both an [FFLONK proof](https://etherscan.io/address/0xfd04b4a61ad6fb5778a370ae39f6150017fb6533#code), which ends in a BN254 pairing, and an [Airbender proof](https://etherscan.io/address/0x82dbeaaa3812a37120662ec8ad9249566e62fa4b#code). Neither is switched off.
- [setProofSystemStatus](https://etherscan.io/address/0x824395c2973754f3c40c0f5184fb97a576271848#code) lets Era's admin switch a proof off. Its [Safe](https://etherscan.io/address/0x4e4943346848c4867f81dfb37c4ca9c5715a7828), four of seven signatures, can do it in one call.
- The [vault](https://etherscan.io/address/0xbed1eb542f9a5aa6419ff3deb921a372681111f6) records 35,564.43 ETH, 19.5 million USDC and 2.0 million USDT for Era, and pays withdrawals proven against its batches.

## Reviewer notes

### Mechanism

verify (EraMultiProofVerifier) asks the calling chain which proof systems it has switched off (line 67), then checks each one still required: the FFLONK proof with 0xfd04b4a6 (line 73), whose check ends in the BN254 pairing precompile, and the Airbender proof (line 82), which must already be recorded in 0x82dbeaaa. Only GkrWhirVerifier 0xf1c0b250 records it (line 113), after checking a GKR proof with WHIR commitments built on keccak, against a setup whose code hash is fixed. So today a forged BN254 proof alone moves nothing: the path is dormant, not closed.

Two things reopen it. setProofSystemStatus on Era's contract is open only to its admin 0x2cf3bd6a, which forwards calls only for the Safe 0x4e494334 (four of seven owners, plain key accounts, no module). It refuses to switch off both proofs, but with the Airbender proof off the FFLONK proof is enough. Second, the chain type manager's owner, ZKsync's governance contract 0xe30dca30, can cut Era's contract directly (executeUpgrade) and so replace its verifier. The attacker still needs a validator's key to submit a proof (Executor line 241). The false batch's messages then withdraw from the shared vault, up to what its tracker records for Era.

Rated MEDIUM (R1/R2, the owner, 2026-12-25; the lead, #5321, 12:37 UTC). The fix is ZKsync's own administration: a governance upgrade to a verifier without the BN254 proof, or the Safe switching that proof off while its owners move to post-quantum accounts. The Safe's switch alone is not a fix, since the same forgeable Safe can switch it back. The hash-based verifier already runs.

### Checks

- eth_getCode at block 26,700,000: 2,824 bytes; not a proxy (no slot, no DELEGATECALL, no upgrade selector); verified on Routescan as EraMultiProofVerifier.
- GkrWhirVerifier (20,389 bytes) walked opcode by opcode: one CALL (markVerified, line 2754), no STATICCALL, DELEGATECALL or CALLCODE, so no curve precompile. The Airbender contract makes no outside call.
- Both verifier legs and GkrWhirVerifier are immutable; none has a setter.
- Value: ETH and the 25 priced tokens the tracker records for Era, as escrow; the vault's card (0xbed1eb54) counts the same money: don't add them up.
- The payout was simulated with a stand-in for the check of a message against Era's batches; no real proof can be forged.
- The older verifier 0x5d5d33b1 still serves chains 232, 325, 388, 2741 and 50104 at the block, so its card stays.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5321: Era used 0x5d5d33b1 before this verifier.
- 2026-12-25: confirmed on #5366: GkrWhirVerifier's code, the Safe's modules and owners, the governance cut route and the value read at the block; MEDIUM kept.
