---
id: safe-4b55fa10-owner-ecdsa-keys
format: 2
title: "Three of five forged owner keys take a Safe's funds and run its voting system"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys take its funds and its roles; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-28
block: 26726000
contract:
  address: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 29024
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: "singleton"
  storage: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  slot: 0
  is: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy runs the Safe 1.4.1 singleton"
  for: [what, evidence-1]
- id: "threshold"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner signatures are needed"
  for: [what, evidence-1, justification]
- id: "owners"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  fn: "getOwners()(address[])"
  is: ["0x3ee06f0e2357fb9b6efda489f7b1b5c06b58ac13", "0x0db522f575afbac82030e9641c444a149635d5ed", "0x04a7c84215301572731864a091777ba14c25a990", "0xe76d5d0c4a32778d1cbdde639fab466fdd29b4fa", "0xbd6514405cab90aef698cd80ae5ee94d1f44ef2c"]
  says: "the five owners"
  for: [what, evidence-1]
- id: "code-3ee0"
  code: "0x3ee06f0e2357fb9b6efda489f7b1b5c06b58ac13"
  is: empty
  says: "owner 0x3ee06f0e has no code"
  for: [what, evidence-1]
- id: "nonce-3ee0"
  nonce: "0x3ee06f0e2357fb9b6efda489f7b1b5c06b58ac13"
  min: 1
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-0db5"
  code: "0x0db522f575afbac82030e9641c444a149635d5ed"
  is: empty
  says: "owner 0x0db522f5 has no code"
  for: [what, evidence-1]
- id: "nonce-0db5"
  nonce: "0x0db522f575afbac82030e9641c444a149635d5ed"
  is: 0
  says: "it has sent no transaction, and no signature of it was found"
  for: [notes]
- id: "code-04a7"
  code: "0x04a7c84215301572731864a091777ba14c25a990"
  is: empty
  says: "owner 0x04a7c842 has no code"
  for: [what, evidence-1]
- id: "nonce-04a7"
  nonce: "0x04a7c84215301572731864a091777ba14c25a990"
  min: 1
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-e76d"
  code: "0xe76d5d0c4a32778d1cbdde639fab466fdd29b4fa"
  is: empty
  says: "owner 0xe76d5d0c has no code"
  for: [what, evidence-1]
- id: "nonce-e76d"
  nonce: "0xe76d5d0c4a32778d1cbdde639fab466fdd29b4fa"
  min: 4
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-bd65"
  code: "0xbd6514405cab90aef698cd80ae5ee94d1f44ef2c"
  is: empty
  says: "owner 0xbd651440 has no code"
  for: [what, evidence-1]
- id: "nonce-bd65"
  nonce: "0xbd6514405cab90aef698cd80ae5ee94d1f44ef2c"
  is: 0
  says: "it has sent no transaction, but it has signed for the multisig"
  for: [notes]
- id: "guard"
  storage: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no transaction guard is set"
  for: [notes]
- id: "modules"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: "ecdsa"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner's signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "member"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 331
  has: "owners[currentOwner] != address(0)"
  says: "the recovered address must be an owner"
  for: [what, evidence-1]
- id: "contract-owner"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)"
  says: "a contract owner is asked through its own isValidSignature(bytes,bytes)"
  for: [justification, action, notes]
- id: "swap"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "the Safe itself can swap an owner"
  for: [justification, action, notes]
- id: "owner-tally"
  call: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  fn: "owner()(address)"
  is: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  says: "it owns the TallyVerifier"
  for: [what, evidence-2, notes]
- id: "admin-registry"
  call: "0x6e04b3430309802092e43e4079f1e50e704fa6e5"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"]
  is: true
  says: "it is the default admin of the VoteRegistry"
  for: [what, notes]
- id: "forged"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  data: "0x6a76120200000000000000000000000040d3fc5a049626f4e4f102d49e58a50ed0fc98670000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000445490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e6a8161911d592885849de10ce7e812b11fdddc5c1c21316715212d78a6fe4f234671e8b698e342b999550d239076dbe91c9ccbe09ebe5ae0a4a0650542bad9c1bc8364bcc2f38c23f8637a1eff9c94d90ca3d5d8c01be85f064bb9264dbce77ba7cfe845029a52550721ef7048123b3fb00a368d09729116d3f85714951f1319d1b2966019bccda4ec170592b7f73d0e5903e82a8ecf2445ed3a2c477bf3636c9d601874579430ba5026f7d35f8fa12b55d9e69878be03b3e82ebfa678490f5c9ba1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4b55fa101dfa399af2fcda83bb9e77bca0009418":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb0337109f4e362652e051f6b8b730370c160f21d52fec6ad63052fa209679a08": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, a transaction they signed makes a stranger the TallyVerifier's prover"
  for: [what, evidence-2, justification]
- id: "forged-short"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  data: "0x6a76120200000000000000000000000040d3fc5a049626f4e4f102d49e58a50ed0fc98670000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000445490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e6a8161911d592885849de10ce7e812b11fdddc5c1c21316715212d78a6fe4f234671e8b698e342b999550d239076dbe91c9ccbe09ebe5ae0a4a0650542bad9c1bc8364bcc2f38c23f8637a1eff9c94d90ca3d5d8c01be85f064bb9264dbce77ba7cfe845029a52550721ef7048123b3fb00a368d09729116d3f85714951f1319d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4b55fa101dfa399af2fcda83bb9e77bca0009418":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb0337109f4e362652e051f6b8b730370c160f21d52fec6ad63052fa209679a08": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "GS020"
  says: "with one signature fewer it is refused"
  for: [evidence-2, notes]
- id: "forged-real"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  data: "0x6a76120200000000000000000000000040d3fc5a049626f4e4f102d49e58a50ed0fc98670000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000445490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e6a8161911d592885849de10ce7e812b11fdddc5c1c21316715212d78a6fe4f234671e8b698e342b999550d239076dbe91c9ccbe09ebe5ae0a4a0650542bad9c1bc8364bcc2f38c23f8637a1eff9c94d90ca3d5d8c01be85f064bb9264dbce77ba7cfe845029a52550721ef7048123b3fb00a368d09729116d3f85714951f1319d1b2966019bccda4ec170592b7f73d0e5903e82a8ecf2445ed3a2c477bf3636c9d601874579430ba5026f7d35f8fa12b55d9e69878be03b3e82ebfa678490f5c9ba1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "GS026"
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: "signed-bd65"
  call: "0x0000000000000000000000000000000000000001"
  data: "0x639cb0dc250093dd9200d07d4ebdc2af896e5968eaa14093a8c352a67f6e1754000000000000000000000000000000000000000000000000000000000000001cca96be732f315e28e7344cd90f6095f2606059d0b6d77415d2d1c401c86fee470ad175b2d6374b91d574e51a0be75f991bee96d463295ebfc17cbdd3850f9f0f"
  is: "0x000000000000000000000000bd6514405cab90aef698cd80ae5ee94d1f44ef2c"
  says: "a signature in an executed transaction of this multisig recovers to 0xbd651440, so its public key is known"
  for: [notes]
- id: "signed-tx-bd65"
  tx: "0xb81c1d65fb831b69faa0e3383cc316518543b88df1b8af5dbd4f9871e7de1d25"
  to: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  ok: true
  says: "the transaction that carries that signature"
  for: [notes]
- id: "tally-gate"
  source: "0x6e04b3430309802092e43e4079f1e50e704fa6e5"
  file: "src/VoteRegistry.sol"
  line: 546
  has: "if (msg.sender != tallyVerifier) revert NotTallyVerifier();"
  says: "the registry takes a tally only from the TallyVerifier"
  for: [notes]
- id: "tally-verifier"
  call: "0x6e04b3430309802092e43e4079f1e50e704fa6e5"
  fn: "tallyVerifier()(address)"
  is: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  says: "which is the one this Safe owns"
  for: [what, notes]
- id: "pool-shares"
  source: "0x6e04b3430309802092e43e4079f1e50e704fa6e5"
  file: "src/VoteRegistry.sol"
  lines: [766, 768]
  has: "roundId, payees, deficitShares, keccak256(abi.encode(roundId, \"matching\"))"
  says: "the shares of the matching pool come from the reported tally"
  for: [notes]
- id: "pool-pays"
  source: "0x6e04b3430309802092e43e4079f1e50e704fa6e5"
  file: "src/VoteRegistry.sol"
  line: 784
  has: "IERC20(r.token).safeTransfer(matchingSplitter, matchingPoolUsed);"
  says: "a round's payout sends its matching pool to that splitter"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both fixes landed: the unaddressed AddressSet/Regen sentence is dropped and the payout now rests on source checks (tally-gate, pool-shares, pool-pays). All 30 checks ok; MEDIUM as one wallet stands."
  claims: "a6d65b08c5c7489dfd50f202f8105dfbf863d977e6958160a50c9f5fe50760a6"
related: []
---

## What happens

This 3-of-5 Safe holds about $29,024 and controls a voting system: its vote registry and the contract that accepts tallies. All five owners are ECDSA keys. A quantum attacker who derives three of them can take the funds and name who reports the votes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner with ecrecover; three of five owners must sign, and all are ECDSA keys.
- In a simulation, three test keys as owners make a stranger the prover of the [TallyVerifier](https://etherscan.io/address/0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867#code); two are refused.

## Reviewer notes

### Mechanism

execTransaction (Safe.sol 1.4.1, line 172) calls checkSignatures, which needs 3 signatures. checkNSignatures takes the scheme from each signature: an owner contract is asked through isValidSignature(bytes,bytes) (315), an owner may approve on chain (321), otherwise ecrecover (325, 329). Three of the five owners have sent transactions, and one more signed for the multisig (signed-bd65), so four public keys are known, and three are enough. No signature of 0x0db522f5 was found.

The registry pays each round's matching pool by the tally the TallyVerifier reports (VoteRegistry.sol 546, 766, 784).

Rated MEDIUM (exposure rubric, step 3) as one wallet: its owners can swap each key for a post-quantum signer contract by a transaction of the Safe (swapOwner), before the keys can be forged.

### Checks

- eth_getCode at block 26,726,000: 171 bytes
- Safe proxy: slot 0 at block 26,726,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,726,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x4b55fa101dfa399af2fcda83bb9e77bca0009418: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,726,000: 0.50 ETH + 1 priced token = $29,024
- Whose money: read from Etherscan's full lists up to block 26,726,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner, present or former, paid in. All of it came from Safe 0xba1951df, which has other owners: 200 WETH and 0.5 ETH. Part of the WETH went to the vote registry and back. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726000.
- 2026-12-28: judgment and checks written; found through cards whose fix rests on this multisig (#5908).
- 2026-12-28: which owners' public keys are known restated from the transactions they sent or signed.
- 2026-12-28: source checks added for the registry's payout; the list of other contracts taken out (#5998).
- 2026-12-31: back to a candidate with whose empty (operator before): the first reading of who paid in shows no answer (#6921).
