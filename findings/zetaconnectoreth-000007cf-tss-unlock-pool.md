---
id: zetaconnectoreth-000007cf-tss-unlock-pool
format: 2
title: Connector releases locked ZETA on one stored key
status: confirmed
severity: LOW
justification: "One forged key releases any ZETA locked here, but one Safe can name a post-quantum account instead by one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  name: "ZetaConnectorEth"
  project: zetachain
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaeb6ddb7708467814d557e340283248be8e43124"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the Safe name an account with post-quantum authorisation as TSS address before any deposit resumes."
evidence_level: source
checks:
- id: only-tss
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 436
  has: if (msg.sender != tssAddress) revert CallerIsNotTss(msg.sender);
  says: the release path accepts only calls from the stored tssAddress
  for:
  - evidence-1
  - what
- id: onreceive-gate
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 581
  has: ) external override onlyTssAddress {
  says: onReceive has the onlyTssAddress gate and no pause gate
  for:
  - evidence-1
  - what
  - notes
- id: onreceive-transfer
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 582
  has: bool success = IERC20(zetaToken).transfer(destinationAddress, zetaValue);
  says: onReceive sends locked ZETA to the destination the call names
  for:
  - evidence-1
  - what
- id: send-paused
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 553
  has: function send(ZetaInterfaces.SendInput calldata input) external override whenNotPaused {
  says: deposits through send are blocked while paused
  for:
  - evidence-2
  - what
  - notes
- id: update-tss
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 463
  has: if (msg.sender != tssAddress && msg.sender != tssAddressUpdater) revert CallerIsNotTssOrUpdater(msg.sender);
  says: the stored key or the updater can replace the TSS address with any other address
  for:
  - notes
  - justification
  - action
- id: unpause-pauser
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 493
  has: function unpause() external onlyPauser {
  says: only the pauser can unpause
  for:
  - notes
  - justification
  - action
- id: paused-now
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - justification
  - what
  - notes
- id: tss-address
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: tssAddress()(address)
  is: "0x70e967acfcc17c3941e87562161406d41676fd83"
  says: the stored TSS address
  for:
  - what
  - notes
- id: tss-updater
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: tssAddressUpdater()(address)
  is: "0xaeb6ddb7708467814d557e340283248be8e43124"
  says: this address can replace the TSS address
  for:
  - justification
  - admin
  - notes
- id: pauser
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: pauserAddress()(address)
  is: "0xaeb6ddb7708467814d557e340283248be8e43124"
  says: the same address is the pauser
  for:
  - notes
  - justification
- id: updater-threshold
  call: "0xaeb6ddb7708467814d557e340283248be8e43124"
  fn: getThreshold()(uint256)
  is: 5
  says: that address is a Safe that needs 5 owner signatures
  for:
  - notes
- id: zeta-token
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: zetaToken()(address)
  is: "0xf091867ec603a6628ed83d274e835539d82e9cc8"
  says: the token the connector releases
  for:
  - what
  - evidence-3
- id: zeta-symbol
  call: "0xf091867ec603a6628ed83d274e835539d82e9cc8"
  fn: symbol()(string)
  is: ZETA
  says: the released token is ZETA
  for:
  - what
  - evidence-3
- id: zeta-held
  call: "0xf091867ec603a6628ed83d274e835539d82e9cc8"
  fn: balanceOf(address)(uint256)
  args: ["0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"]
  is: 0
  says: the connector holds no ZETA
  for:
  - justification
  - what
  - evidence-3
  - notes
- id: tss-eoa
  code: "0x70e967acfcc17c3941e87562161406d41676fd83"
  is: empty
  says: the TSS address is a plain account, not a contract
  for:
  - what
  - notes
- id: tss-nonce
  nonce: "0x70e967acfcc17c3941e87562161406d41676fd83"
  min: 79221
  says: the TSS key has sent transactions, so its public key is on chain
  for:
  - what
  - notes
- id: impl-slot
  storage: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 impl slot is empty, so the contract is not a proxy
  for:
  - notes
- id: admin-slot
  storage: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty, so the contract is not a proxy
  for:
  - notes
- id: zeta-addresses
  ref: https://github.com/zeta-chain/protocol-contracts-evm/blob/68e25bf468565a8c139a413232da4aabfdd970db/data/addresses.mainnet.json
  says: the connector team's contract repository lists this address as its connector on Ethereum
  for:
  - project
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyTssAddress gate (ZetaConnectorEth.sol:581) and transfer (582) read; TSS is an EOA with nonce 79221; paused=true and ZETA balance 0 settle the dormant state stated."
  claims: "485d99238d147c994dfcdc4a552c1b2ace20eba8b34ade4421c97364c510a0ae"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW follows by design: updateTssAddress (line 463) lets the 5-of-n Safe or the key name any non-zero account, so a post-quantum one; justification and History do not lean on balance or pause."
  claims: "282a653627f1ed6b006f5b4ca6a048c2281ffd17037faa42a3a71a50322e9328"
related:
- erc20custody-0bad40d9-tss-withdrawer-releases-pool
---

## What happens

This connector releases locked ZETA to any address named by a call from one stored address, a plain account that has sent transactions. A quantum computer could derive its key. The connector holds no ZETA and is paused, so nothing can be taken now.

## Evidence

- [onReceive sends the locked ZETA](https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code) only on calls from the stored TSS address.
- [send locks deposits](https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code) and is blocked while the contract is paused.
- [The connector's ZETA balance](https://etherscan.io/token/0xf091867ec603a6628ed83d274e835539d82e9cc8?a=0x000007cf399229b2f5a4d043f20e90c9c98b7c6a) is zero.

## Reviewer notes

### Mechanism

onReceive (lines 574-592, gate at 581) transfers ZETA to any destinationAddress, gated only by onlyTssAddress; there is no pause gate on it. The TSS address (tss-address) is an account with empty code and a nonce above 79,000 (tss-eoa, tss-nonce), so its public key is on chain. updateTssAddress (463) lets the stored key or the updater swap in another address, but only an address: the signature scheme (a bare msg.sender compare) cannot change without a new contract. The updater and the pauser are one Safe needing 5 signatures (tss-updater, pauser, updater-threshold). The contract is not a proxy (EIP-1967 slots read zero at the block).

### Checks

- State at the block (rule 7): paused is true (paused-now) and the ZETA balance is 0 (zeta-held), so the path is dormant. Reopening needs the Safe to call unpause (unpause-pauser) and ZETA to be locked again through send (send-paused); onReceive itself needs only a balance.
- Rating, quantum-exposure rubric: (1) a quantum attacker holding the TSS key could release any ZETA locked here, but none is; (2) the Safe can replace the address, not the scheme; (3) LOW: the check only compares the caller with a stored account, and the Safe can name any other account by updateTssAddress, so a post-quantum one (the census rule on #209, 2026-12-26). The empty balance and the pause on deposits are no reason.
- Not read: other tokens the connector may hold ($1 of priced tokens by the scaffold); value.usd is the tool's.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
- 2026-12-12: #2063: re-read at the block; removed claims no check read (custody link, activity, counts); added balance, updater Safe, pauser, EOA and source checks; LOW kept, wording no longer says pool.
- 2026-12-12: #2063: second reader confirmed after an independent reviewer pass.
- 2026-12-28: reason line corrected (#5908): it had cited the empty balance and the pause. LOW kept: a setting that can name an account.
