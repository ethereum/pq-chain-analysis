---
id: dualityv4zk-b7f6c893-groth16-bls12-381
format: 2
title: DualityV4ZK privacy pool pays out on proofs a quantum attacker could forge
status: confirmed
severity: CRITICAL
justification: "A forged BLS12-381 Groth16 proof withdraws any note; the verifiers are fixed and the owner sets only fees."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-28
block: 26731353
contract:
  address: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  name: "DualityV4ZK"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x959307f4825affeff3440aee985633bbe503cae5"
value:
  usd: 7
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a pool with a hash-based (STARK or WHIR) proof check and tell depositors to withdraw and move to it."
evidence_level: source
checks:
- id: withdraw-proof
  source: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  file: DualityV4ZK.sol
  line: 525
  has: 'if (!_verifyWithdraw(proof, pub)) revert("invalid proof");'
  says: a withdrawal goes through only if the withdraw verifier accepts its proof
  for: [what, evidence-1, justification]
- id: withdraw-pays
  source: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  file: DualityV4ZK.sol
  lines: [541, 545]
  has: "if (asset == ASSET_ETH) { _payETH(recipient, amountW - relayerFee); if (relayerFee > 0) _payETH(msg.sender, relayerFee); } else { require(token.transfer(recipient, amountW - relayerFee), \"token out\");"
  says: an accepted withdrawal pays the amount named in its public inputs to the recipient named there
  for: [what, justification]
- id: trade-proof
  source: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  file: DualityV4ZK.sol
  line: 429
  has: 'if (!_verifySpend(proof, pub)) revert("invalid proof");'
  says: a private trade spends a note only if the spend verifier accepts its proof
  for: [what, notes]
- id: verifiers-immutable
  source: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  file: DualityV4ZK.sol
  lines: [141, 142]
  has: "IVerifierSpendZK public immutable verifierSpend; IVerifierWithdrawZK public immutable verifierWithdraw;"
  says: both verifiers are fixed when the pool is deployed
  for: [justification, action, upgradeable]
- id: owner-fees-only
  source: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  file: DualityV4ZK.sol
  line: 568
  has: "function setRelayerFeeBps(uint256 newBps) external onlyOwner {"
  says: besides claimFees (line 560), the owner's only power is the relayer fee
  for: [justification, notes]
- id: no-upgrade
  selector: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: the pool has no upgrade function
  for: [justification, upgradeable]
- id: no-upgrade-2
  selector: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: "upgradeTo(address)"
  absent: true
  says: nor the older upgrade function
  for: [upgradeable]
- id: withdraw-verifier
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: "verifierWithdraw()(address)"
  is: "0x7214b0db334472110ee6976781b94d556591c3b2"
  says: withdrawals are checked by VerifierSideBWithdraw
  for: [what, evidence-2]
- id: spend-verifier
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: "verifierSpend()(address)"
  is: "0x308178a05a5514913fc0f74c35753148c31f66a6"
  says: private trades are checked by VerifierSideBSpend
  for: [notes]
- id: bls12-381-pairing
  source: "0x7214b0db334472110ee6976781b94d556591c3b2"
  file: VerifierSideBWithdraw.sol
  line: 40
  has: "uint256 constant BLS12_PAIRING_CHECK = 0x0f;"
  says: the withdraw verifier decides with the BLS12-381 pairing precompile (EIP-2537)
  for: [what, evidence-2]
- id: notes-outstanding
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: "outstandingETH()(uint256)"
  is: 4000000000000000
  says: notes worth 0.004 ETH are deposited in the pool at the block
  for: [notes, whose]
- id: weth
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: "nativeETH()(bool)"
  is: false
  says: the pool holds ETH as WETH
  for: [notes]
- id: forged-withdraw
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  data: "0x6ac49ea30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001358b116c3f90369642e3fa2e7400afb0cb55c4c4dda6183ceb68155d76a9ffe900000000000000000000000000000000000000000000000000000000000030390000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000e35fa931a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76167f2f41d10d4114ed7b8334a99e67cf58199a701006ad4229431f91fa85f059000000000000000000000000000000000000000000000000000000006b32db67006ba5f2bff42272644513d73254b7dd44e8ed83d4944220c08d9107a34d93c7"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7214b0db334472110ee6976781b94d556591c3b2":
      code: "0x600160005260206000f3"
  is: "0x"
  says: "with a withdraw verifier that accepts the proof, a stranger withdraws all 0.004 ETH of notes without owning one"
  for: [what, evidence-1, justification, notes]
- id: forged-refused
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  data: "0x6ac49ea30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001358b116c3f90369642e3fa2e7400afb0cb55c4c4dda6183ceb68155d76a9ffe900000000000000000000000000000000000000000000000000000000000030390000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000e35fa931a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76167f2f41d10d4114ed7b8334a99e67cf58199a701006ad4229431f91fa85f059000000000000000000000000000000000000000000000000000000006b32db67006ba5f2bff42272644513d73254b7dd44e8ed83d4944220c08d9107a34d93c7"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "invalid proof"
  says: "the same withdrawal is refused by the verifier as deployed"
  for: [what, evidence-1, notes]
- id: weth-held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"]
  is: 4226995298735403
  says: "the pool holds 0.004227 WETH"
  for: [whose, notes]
- id: fees-held
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: accruedFeesETH()(uint256)
  is: 226995298735403
  says: "0.000227 of it is fees for the operator's fee recipient"
  for: [whose, notes]
- id: token-outstanding
  call: "0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76"
  fn: outstandingToken()(uint256)
  is: 0
  says: "no notes in the pool's token are outstanding"
  for: [notes]
- id: spend-pairing
  source: "0x308178a05a5514913fc0f74c35753148c31f66a6"
  file: VerifierSideBSpend.sol
  line: 40
  has: "uint256 constant BLS12_PAIRING_CHECK = 0x0f;"
  says: "the spend verifier decides with the same pairing precompile"
  for: [notes]
sources:
- who: "skylenet:T-01a2be7e-376b-747c-abad-0806d1f6d783, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by source and checks: withdraw pays on the proof alone (DualityV4ZK.sol 525, 541 to 545), both verifiers are immutable Groth16 on BLS12-381, and the owner only claims fees."
  claims: "37b0a3ddbbbe81ef0227520eb996028155dbfb9b372093c79da21199406856ec"
related:
- l1tokenvault-f127aef6-groth16-bls12-381
---

## What happens

DualityV4ZK is a privacy pool beside a Uniswap v4 pool: users deposit ETH or a token as private notes and spend or withdraw them with Groth16 proofs on BLS12-381. A recovered setup trapdoor forges a withdrawal of any amount of the outstanding notes, and nothing can change its verifiers.

## Evidence

- The [verified source](https://etherscan.io/address/0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76#code) pays a withdrawal once its proof passes, and fixes both verifiers at deployment.
- The [withdraw verifier](https://etherscan.io/address/0x7214b0db334472110ee6976781b94d556591c3b2#code) decides with the BLS12-381 pairing precompile.

## Reviewer notes

### Mechanism

withdraw (DualityV4ZK.sol 515-549) checks the root, nullifier, field bounds, chain, vault, pool and deadline, and that the public inputs hash to their stated params hash; only the Groth16 proof (line 525, via the immutable verifierWithdraw) ties them to a real note. It then pays the named recipient from outstandingETH or outstandingToken. privacyTrade (423-432) spends a note through verifierSpend the same way. Both verifiers are Groth16 on BLS12-381 (EIP-2537 pairing 0x0f), whose trusted-setup trapdoor a quantum computer, or classical attacks below 128 bits, recovers. The owner (immutable) can only claim fees and set the relayer fee (560-572); there is no upgrade. Depositors leave only by a proof to the same verifier. Notes worth 0.004 ETH are outstanding at the block, and none in the token; the pool holds 0.004227 WETH, 0.000227 of it fees for the operator's fee recipient. With a withdraw verifier that accepts the proof, a stranger withdraws all the notes.

### Checks

- eth_getCode at block 26,731,353: 18,967 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,731,353: 0x959307f4825affeff3440aee985633bbe503cae5
- Sourcify for 0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76: verified, name DualityV4ZK
- value at block 26,731,353: 0.00 ETH + 1 priced token = $7

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26731353.
- 2026-12-28: filed for #6226; created at block 26,728,831 with its two verifiers and Poseidon2 libraries.
- 2026-12-28: whose set to mixed and checks of the forged withdrawal, what the pool holds and the spend pairing added from the reading on #6249.
