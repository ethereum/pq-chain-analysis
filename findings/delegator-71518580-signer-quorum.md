---
id: delegator-71518580-signer-quorum
format: 2
title: "Verus bridge trusts notarizations signed by 8 of 15 forgeable notary keys"
status: confirmed
severity: MEDIUM
justification: "Eight forged keys notarize a false Verus state and release the bridge's funds; notaries must act to change it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  name: "Delegator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x71518580f36feceffe0721f06ba4703218cd7f63#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 7348
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the notaries to post-quantum signatures and point the bridge to logic that checks them."
evidence_level: source
checks:
- id: "deleg"
  source: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  file: "contracts/Main/Delegator.sol"
  lines: [90, 92]
  has: "setLatestData(bytes,bytes32,uint32,bytes)"
  says: "setLatestData delegatecalls the VerusNotarizer entry of contracts in this contract's storage"
  for:
  - what
  - evidence-1
- id: "impl4"
  call: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  fn: "contracts(uint256)(address)"
  args: [4]
  is: "0x9ce91Aa0f6D1D316a9535A36951143bc141318B8"
  says: "the VerusNotarizer logic this contract runs"
  for:
  - what
  - evidence-1
- id: "rec"
  source: "0x9ce91aa0f6d1d316a9535a36951143bc141318b8"
  file: "contracts/VerusNotarizer/VerusNotarizer.sol"
  line: 96
  has: "if (ecrecover(hashedNotarizationByID, _vs[i]-4, _rs[i], _ss[i]) != notaryAddressMapping[notaryAddresses[i]].main)"
  says: "each notary signature is recovered with ecrecover and must equal that notary's stored main key"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "quorum"
  source: "0x9ce91aa0f6d1d316a9535a36951143bc141318b8"
  file: "contracts/VerusNotarizer/VerusNotarizer.sol"
  line: 106
  has: "if(i < ((notaries.length >> 1) + 1 ))"
  says: "a notarization needs more than half of the notaries' signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "count"
  storage: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  slot: 119
  is: "0x000000000000000000000000000000000000000000000000000000000000000f"
  says: "the notaries array holds 15 notaries"
  for:
  - what
  - evidence-1
  - justification
- id: "recover"
  source: "0x133b35b7fc846f1a382c05899a52f48440f393cc"
  file: "contracts/VerusNotarizer/NotaryTools.sol"
  lines: [130, 136]
  has: "updateNotarizer(_newRecoveryInfo.notarizerID, _newRecoveryInfo.contracts[0], "
  says: "recoverWithRecoveryAddress installs new main and recovery keys when the stored recovery key signs"
  for:
  - evidence-3
- id: "recover-key"
  source: "0x133b35b7fc846f1a382c05899a52f48440f393cc"
  file: "contracts/VerusNotarizer/NotaryTools.sol"
  lines: [128, 133]
  has: "if (signer != notaryAddressMapping[_newRecoveryInfo.notarizerID].recovery)"
  says: "a main key is replaced only with the recovery key's ECDSA signature; no direct call replaces it"
  for:
  - evidence-3
  - justification
- id: "submitter"
  source: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  file: "contracts/Main/Delegator.sol"
  line: 88
  has: "function setLatestData(bytes calldata serializedNotarization, bytes32 txid, uint32 n, bytes calldata data) external {"
  says: "setLatestData is external in the Delegator; no sender restriction stands before a relayer"
  for:
  - notes
- id: "submitter-logic"
  source: "0x9ce91aa0f6d1d316a9535a36951143bc141318b8"
  file: "contracts/VerusNotarizer/VerusNotarizer.sol"
  lines: [49, 50]
  has: ") external {"
  says: "the notarizer logic's setLatestData entry is external and checks no sender"
  for:
  - notes
- id: "waits-proofs"
  source: "0x9ce91aa0f6d1d316a9535a36951143bc141318b8"
  file: "contracts/VerusNotarizer/VerusNotarizer.sol"
  line: 265
  has: "proofs[bytes32(uint256(uint32(uint256(proposer >> FORKS_DATA_OFFSET_FOR_HEIGHT))))] = abi.encodePacked(stateRoot,"
  says: "a passing notarization stores the proof roots that bridge proofs return"
  for:
  - what
  - evidence-2
  - justification
- id: "waits-imports"
  source: "0x9ce91aa0f6d1d316a9535a36951143bc141318b8"
  file: "contracts/VerusBridge/SubmitImports.sol"
  line: 401
  has: "bytes memory proposerBytes = bestForks[0];"
  says: "imports read the confirmed notarization that setLatestData stores"
  for:
  - what
  - evidence-2
- id: "submit-imports"
  source: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  file: "contracts/Main/Delegator.sol"
  line: 60
  has: "function submitImports(VerusObjects.CReserveTransferImport calldata data) external {"
  says: "bridge users submit imports that rely on the stored notarization"
  for:
  - what
  - evidence-2
  - whose
- id: "autohalt"
  source: "0x133b35b7fc846f1a382c05899a52f48440f393cc"
  file: "contracts/VerusNotarizer/NotaryTools.sol"
  lines: [48, 50]
  has: "if (revokedCount > 3) {"
  says: "more than 3 revoked notaries halt imports"
  for:
  - notes
- id: "payable"
  source: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  file: "contracts/Main/Delegator.sol"
  line: 41
  has: "function sendTransfer(VerusObjects.CReserveTransfer calldata _transfer) external payable"
  says: "users send ETH into the bridge with their transfers"
  for:
  - what
  - whose
- id: "key0"
  call: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  fn: "notaryAddressMapping(address)(address,address,uint8)"
  args: ["0x8ee558664ed502070f397A20A03012D77795bCc6"]
  is: ["0x6EdD140E9b6f0384253741908Cc238F3bD929B39", "0xb485193Ec306C9B6621A30F53273E386f5656eBe", 1]
  says: "notary 0 has a stored main key, a recovery key and is valid"
  for:
  - notes
- id: "upg"
  source: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  file: "contracts/Main/Delegator.sol"
  line: 166
  has: "function upgradeContracts(bytes calldata data) external payable returns (uint8) {"
  says: "the bridge replaces its logic contracts through its upgrade manager"
  for:
  - justification
  - action
  - notes
- id: "upg-vote"
  source: "0xfc98c062c682c6681cb1d954552fd6291e477f3c"
  file: "contracts/VerusBridge/UpgradeManager.sol"
  line: 65
  has: "getVoteCount(contractsHash) > WINNINGAMOUNT"
  says: "an upgrade passes only after enough votes, which notarizations carry"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: setLatestData delegatecalls VerusNotarizer, which recovers each notary's main key with ecrecover (line 96) and needs more than half of 15 (line 106); imports read that state, and keys change only by recovery-key signatures"
  claims: "2bcb5e748d56f556fc3e786eba48b2139dd414719b00f7333964678873e0655a"
related:
- delegator-71518580-rotate-signer-before-migrating
---

## What happens

The Verus bridge on Ethereum pays out what a notarized Verus state proves. A notarization needs ECDSA signatures from 8 of its 15 notaries. A quantum attacker who derives eight keys can notarize a false state and claim the ETH and tokens in the bridge.

## Evidence

- [The notarizer](https://etherscan.io/address/0x9ce91aa0f6d1d316a9535a36951143bc141318b8#code) recovers each notary's signature with ecrecover and needs more than half of the notaries.
- Imports pay out against the [state](https://etherscan.io/address/0x9ce91aa0f6d1d316a9535a36951143bc141318b8#code) that a passing notarization stored.
- A notary's key is replaced only with its [recovery key's](https://etherscan.io/address/0x133b35b7fc846f1a382c05899a52f48440f393cc#code) ECDSA signature.

## Reviewer notes

### Mechanism

setLatestData, which any account may send, delegatecalls VerusNotarizer: ecrecover against notaryAddressMapping[].main, quorum notaries.length / 2 + 1 (8 of 15). It stores bestForks and proofs, which submitImports and getProof read to release ETH and tokens. More than three revoked notaries halt imports, so a watching notary set can stop a forgery in progress. upgradeContracts replaces the logic contracts once enough recent notarizations voted for them (UpgradeManager.sol 65), so forged notarizations can also vote. Rated MEDIUM (exposure rubric, step 3): new logic contracts are needed, which takes the notaries acting together.

### Checks

- eth_getCode at block 26,700,000: 24,447 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x71518580f36feceffe0721f06ba4703218cd7f63: verified, name Delegator
- value at block 26,700,000: 0.13 ETH + 12 priced tokens = $7,348
- Ruled out: a caller check on setLatestData: none stands before a relayer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: new logic contracts that the notaries vote in).
