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
  for: [notes]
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
- id: "timelock-is-validator"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "isValidator(address)(bool)"
  args: ["0x2e5110cf18678ec99818bfaa849b8c881744b776"]
  is: true
  says: "Era takes batches from this timelock"
  for: [what, notes, evidence-2, evidence-3]
- id: "timelock-code"
  storage: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000026c45df28dabb4dc43fc980913c0501cbc3d69f2"
  says: "the timelock runs the verified ValidatorTimelock code"
  for: [notes]
- id: "delay-24h"
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getExecutionDelay(address)(uint32)"
  args: ["0x32400084c286cf3e17e7b677ea9583e60a000324"]
  is: 86400
  says: "a batch of Era waits 86,400 seconds, 24 hours, between its commitment and its execution"
  for: [what, notes, evidence-3]
- id: "delay-enforced"
  source: "0x26c45df28dabb4dc43fc980913c0501cbc3d69f2"
  file: "contracts/state-transition/validators/ValidatorTimelock.sol"
  lines: [347, 348]
  has: "if (block.timestamp < commitBatchTimestamp + delay) { revert TimeNotReached(commitBatchTimestamp + delay, block.timestamp);"
  says: "the timelock refuses to execute a batch before the delay has passed"
  for: [what, notes, evidence-3]
- id: "delay-safe-refused"
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  data: "0xc84c8f4c00000000000000000000000032400084c286cf3e17e7b677ea9583e60a0003240000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  reverts_with: "Ownable: caller is not the owner"
  says: "Era's Safe cannot shorten the delay"
  for: [notes]
- id: "delay-governance"
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  data: "0xc84c8f4c00000000000000000000000032400084c286cf3e17e7b677ea9583e60a0003240000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  is: "0x"
  says: "ZKsync's governance contract can change the delay"
  for: [notes]
- id: "safe-shortcut"
  call: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  data: "0x69340beb0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000032400084c286cf3e17e7b677ea9583e60a000324000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044f4560a6600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e5110cf18678ec99818bfaa849b8c881744b776000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044b1819c2b00000000000000000000000032400084c286cf3e17e7b677ea9583e60a000324000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000"
  from: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  is: "0x"
  says: "one call from the Safe switches the Airbender proof off and names a new validator on the timelock"
  for: [what, notes, evidence-2, justification]
- id: "validator-other-refused"
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  data: "0xb1819c2b00000000000000000000000032400084c286cf3e17e7b677ea9583e60a000324000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot name a validator"
  for: [notes]
- id: "approvals-code"
  storage: "0xdc26b08f0335b68721f64001c38b05d0bc9b539d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000068545205071116fda0b887e91e334ba40e98376a"
  says: "the usual validator contract runs the verified EraMultisigValidator code"
  for: [notes]
- id: "approvals-three"
  call: "0xdc26b08f0335b68721f64001c38b05d0bc9b539d"
  fn: "threshold()(uint256)"
  is: 3
  says: "the usual route needs three approvals before a batch executes"
  for: [what, notes, evidence-2]
- id: "approvals-check"
  source: "0x68545205071116fda0b887e91e334ba40e98376a"
  file: "contracts/state-transition/validators/EraMultisigValidator.sol"
  lines: [206, 207]
  has: "if (getApprovals(approvedHash) < threshold) { revert NotEnoughSignatures();"
  says: "only this contract, one step above the timelock, asks for the approvals"
  for: [what, notes, evidence-2]
- id: "approvals-above"
  call: "0xdc26b08f0335b68721f64001c38b05d0bc9b539d"
  fn: "validatorTimelock()(address)"
  is: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  says: "the usual route forwards to the timelock, where the Safe names a validator directly"
  for: [what, notes, evidence-2]
- id: "council"
  call: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  fn: "securityCouncil()(address)"
  is: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  says: "ZKsync's governance contract takes freezes from this Security Council"
  for: [what, notes, evidence-3]
- id: "council-freeze"
  call: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  data: "0x314e6ebe"
  from: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  is: "0x"
  says: "the Security Council can freeze the chains at once"
  for: [what, notes, evidence-3]
- id: "freeze-soft"
  source: "0xad417a02cd56e535703404ded7c8c5bafe088dee"
  file: "src/ProtocolUpgradeHandler.sol"
  line: 60
  has: "uint256 internal constant SOFT_FREEZE_PERIOD = 12 hours;"
  says: "a soft freeze lasts 12 hours"
  for: [what, notes, evidence-3]
- id: "freeze-hard"
  source: "0xad417a02cd56e535703404ded7c8c5bafe088dee"
  file: "src/ProtocolUpgradeHandler.sol"
  line: 64
  has: "uint256 internal constant HARD_FREEZE_PERIOD = 7 days;"
  says: "a hard freeze lasts 7 days, so a freeze only delays"
  for: [what, notes, evidence-3]
- id: "author"
  source: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  file: "contracts/state-transition/verifiers/EraMultiProofVerifier.sol"
  line: 28
  has: "/// @author Matter Labs"
  says: "the verified source names Matter Labs, the ZKsync team"
  for: [project, notes]
- id: fix-ctm
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getChainTypeManager()(address)
  is: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  says: Era's chain type manager is this contract
  for:
  - notes
- id: fix-ctm-owner
  call: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  fn: owner()(address)
  is: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  says: ZKsync's protocol upgrade handler owns the chain type manager
  for:
  - notes
  - justification
  - action
- id: fix-gov-cuts-era
  call: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  data: '0xe34a329a0000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  is: 0x
  says: called by the upgrade handler, the manager cuts Era's contract (empty cut here)
  for:
  - notes
  - justification
  - action
- id: fix-stranger-refused
  call: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  data: '0xe34a329a0000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: any other account is refused
  for:
  - notes
- id: fix-era-safe-refused
  call: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  data: '0xe34a329a0000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4e4943346848c4867f81dfb37c4ca9c5715a7828'
  reverts: true
  says: Era's own admin Safe cannot cut its contract
  for:
  - notes
- id: fix-council
  call: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  fn: securityCouncil()(address)
  is: '0x29d2e773a31c07d375c50f0110422832bd044d08'
  says: the upgrade handler names the Security Council
  for:
  - notes
- id: fix-council-code
  code: '0x29d2e773a31c07d375c50f0110422832bd044d08'
  is: contract
  says: the Security Council is a deployed contract
  for:
  - notes
- id: fix-not-frozen
  call: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  fn: protocolFrozenUntil()(uint256)
  is: 0
  says: the upgrade handler is not frozen at the block
  for:
  - notes
- id: fix-boojum-off
  call: '0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8'
  fn: requiredProofSystems(uint8)(uint8)
  args:
  - 1
  is: 2
  says: with the BN254 proof switched off, the Airbender proof alone is required
  for:
  - notes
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
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Safe's call switches off the second proof and names a validator on the timelock; batches wait 24 hours, governance alone changes the delay, and the Council freeze lasts 12 hours or 7 days."
  claims: "1ba737eb357e52e62f947aee2e7f52e3dc0d414951b2a4285a44e81c3a36c8d4"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 75 checks ok; the fix-* checks show ZKsync's handler owns Era's chain type manager and can cut Era's diamond, the Safe and strangers cannot, so governance can remove the BN254 proof."
  claims: "38e5690976d1ed6252503de3d1ac264bd33493228545fe6d648c6828a7c9cbea"
related: [l1nativetokenvault-bed1eb54-snark-proof-release, dualverifier-5d5d33b1-bn254-batch-proof]
---

## What happens

ZKsync Era needs two proofs per batch: one over the BN254 curve, one hash-based. An attacker forges the first and, with four forged keys of Era's admin Safe, switches off the second and names a validator. A false batch then withdraws Era's $78 million after 24 hours. A freeze only delays it.

## Evidence

- [This verifier](https://etherscan.io/address/0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8#code) wants both an [FFLONK proof](https://etherscan.io/address/0xfd04b4a61ad6fb5778a370ae39f6150017fb6533#code), which ends in a BN254 pairing, and an [Airbender proof](https://etherscan.io/address/0x82dbeaaa3812a37120662ec8ad9249566e62fa4b#code). Neither is switched off.
- Four of its seven owners let Era's admin [Safe](https://etherscan.io/address/0x4e4943346848c4867f81dfb37c4ca9c5715a7828) [switch a proof off](https://etherscan.io/address/0x824395c2973754f3c40c0f5184fb97a576271848#code) and name its own validator on the [timelock](https://etherscan.io/address/0x2e5110cf18678ec99818bfaa849b8c881744b776), past the [three approvals](https://etherscan.io/address/0xdc26b08f0335b68721f64001c38b05d0bc9b539d) usually needed.
- The [timelock](https://etherscan.io/address/0x2e5110cf18678ec99818bfaa849b8c881744b776) holds a batch 24 hours; ZKsync's [Security Council](https://etherscan.io/address/0x29d2e773a31c07d375c50f0110422832bd044d08) can freeze Era then, which delays but doesn't fix. The [vault](https://etherscan.io/address/0xbed1eb542f9a5aa6419ff3deb921a372681111f6) records 35,564 ETH, 19.5m USDC and 2.0m USDT for Era.

## Reviewer notes

### Mechanism

verify (EraMultiProofVerifier) asks the calling chain which proof systems it has switched off (line 67), then checks each one still required: the FFLONK proof with 0xfd04b4a6 (line 73), whose check ends in the BN254 pairing precompile, and the Airbender proof (line 82), which must already be recorded in 0x82dbeaaa. Only GkrWhirVerifier 0xf1c0b250 records it (line 113), after checking a GKR proof with WHIR commitments built on keccak, against a setup whose code hash is fixed. So today a forged BN254 proof alone moves nothing: the path is dormant, not closed.

Two things reopen it. setProofSystemStatus on Era's contract is open only to its admin 0x2cf3bd6a, which forwards calls only for the Safe 0x4e494334 (four of seven owners, plain key accounts, no module). With the Airbender proof off, the FFLONK proof is enough. Second, ZKsync's governance contract 0xe30dca30 can cut Era's contract directly (executeUpgrade) and so replace its verifier. No validator key is needed: the admin also grants validator roles on the timelock 0x2e5110cf, which skips 0xdc26b08f, the contract above it that asks for three one-time-key approvals. The false batch's messages then withdraw what the tracker records for Era.

Three things slow this and are not a fix. The timelock holds each batch 24 hours; only ZKsync's governance can change that. In that time the Security Council can freeze the chains, 12 hours or 7 days. The approvals stop only a validator of the usual route.

Rated MEDIUM (R1/R2, the owner, 2026-12-25). The fix is ZKsync's own: a governance upgrade to a verifier without the BN254 proof, or the Safe switching it off while its owners move to post-quantum accounts; the switch alone is not, since the forgeable Safe can switch it back.

### Checks

- eth_getCode at block 26,700,000: 2,824 bytes; not a proxy; verified on Routescan as EraMultiProofVerifier.
- GkrWhirVerifier walked opcode by opcode: one CALL (markVerified), so no curve precompile. It and both verifier legs are immutable.
- Value: ETH and the 25 priced tokens the tracker records for Era, as escrow; the vault's card (0xbed1eb54) counts the same money.
- Run on a fork at the block, with only the pairing's answer replaced: four test keys on the Safe, a new validator, the open batches reverted, a false batch committed and proven, 24 hours, then all recorded ETH, USDC and USDT paid. Refused: three keys, the real pairing, the second proof left on, a payout before 24 hours, and any payout after a freeze.
- The older verifier 0x5d5d33b1 still serves chains 232, 325, 388, 2741 and 50104 at the block.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5321: Era used 0x5d5d33b1 before this verifier.
- 2026-12-25: confirmed on #5366; MEDIUM kept.
- 2026-12-26: run end to end for #5321; the 24-hour wait, the freeze and the Safe's own validator added; a validator's key is not needed. MEDIUM kept.
- 2026-12-27: #5776: actor checks.
