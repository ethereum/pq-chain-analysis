---
id: celerledger-4f7f56d5-signature-rechecked
format: 2
title: Celer ledger peers moving to real code can void co-signed channel states
status: confirmed
severity: CRITICAL
justification: A peer that relied on a co-signed state loses what it was paid, and nobody can change the ledger.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  name: CelerLedger
  project: celer-network
  code: verified
  code_url: https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code
  copies: 2
  family: 0836d446345303d9c11613cd5bab1f3e
  admin: '0x38c80cb3e6aa2cde82fbbf3ee133913af1a69486'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-loss
action: Have peers snapshot or settle their channels' latest co-signed states before EIP-8151 activates.
evidence_level: source
checks:
- id: cosig
  source: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  file: CelerLedger.sol
  lines:
  - 1606
  - 1608
  has: if (addr != _c.peerProfiles[i].peerAddr) {
  says: each of the two signatures must recover with ECDSA to the stored peer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settle-cosig
  source: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  file: CelerLedger.sol
  line: 2385
  has: require(c._checkCoSignatures(stateHash, sigs), "Check co-sigs failed");
  says: every non-empty state in a settlement needs both peers' signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: null-single
  source: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  file: CelerLedger.sol
  lines:
  - 2405
  - 2411
  has: sigs.length == 1 && c._checkSingleSignature(stateHash, sigs[0]),
  says: one peer alone can start a settlement from the empty state
  for:
  - justification
  - what
- id: confirm-pays
  source: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  file: CelerLedger.sol
  lines:
  - 2478
  - 2513
  has: '[peerProfiles[0].peerAddr, peerProfiles[1].peerAddr],'
  says: after the deadline the stored balances are paid to the peers with no signature
  for:
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation
  for:
  - evidence-2
  - justification
- id: lib-linked
  bytecode: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  has: 730d0c1e10fff4b19802bf74c535bcb82e48d54a08
  says: the ledger's code holds the LedgerOperation library address it delegates to
  for:
  - notes
- id: wallet
  call: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  fn: getCelerWallet()(address)
  is: '0xa6cd930fc92f1634d8183af2fb86bd1766f2f82a'
  says: the wallet that holds this ledger's channel deposits
  for:
  - evidence-2
  - whose
- id: wallet-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa6cd930fc92f1634d8183af2fb86bd1766f2f82a'
  is: '382875335943561795916'
  says: the channel wallet holds about 383 ETH
  for:
  - evidence-2
  - whose
- id: wallet-pays
  source: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  file: CelerLedger.sol
  line: 2703
  has: _self.celerWallet.withdraw(_channelId, _tokenAddr, _receivers[i], _amounts[i]);
  says: payouts come from the wallet
  for:
  - evidence-2
  - whose
- id: ledger-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  is: 0
  says: ledger holds no ETH
  for:
  - whose
- id: snapshot
  source: '0x4f7f56d57607e346ff8719c9f34cba3bbccae71f'
  file: CelerLedger.sol
  line: 3284
  has: function snapshotStates(bytes calldata _signedSimplexStateArray) external {
  says: peers can record co-signed states on chain at any time
  for:
  - action
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-4f7f56d5, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: the deposits at stake are in the CelerWallet escrow 0xa6cd93… (~383 ETH), not at
    this address ($0); the card should say so; action: ERC-1271 for code peers lets the migrated payer refuse its
    old state; the fix is to settle or snapshot channels before activation (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: CelerLedger (this address runs the ledger; the co-signature check is in the LedgerOperation library
    it delegate-calls at 0x0d0c1e10): intendSettle needs ECDSA signatures that recover to both peers for any non-empty
    state, one peer alone can start from the empty state, and confirmSettle pays the stored balances after the deadline.
    A payer that starts a settlement and then moves to real code voids the newer co-signed state. PQ-15, CRITICAL:
    not a proxy. Refuter objected twice, both accepted: the money sits in the CelerWallet escrow (about 383 ETH,
    possibly shared with other ledgers), not at the ledger (bash): evidence-2 and whose now say so with the wallet-pays
    and ledger-eth checks; and an ERC-1271 fix would let the migrated payer refuse its old state, so the action
    now asks peers to snapshot or settle their latest co-signed states before activation (snapshotStates, line 3284).'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: null-single lets a payer settle alone from the empty state; settle-cosig needs both peers; the receiver cannot make the payer vouch; ECDSA (line 1152) gets all gas"
  claims: "11388d6aebb30af0a533acde61e66a4dba4d405a9361751c79aa1dc1d0ed969c"
related: []
---

## What happens

Celer's ledger settles a channel on a state both peers signed. A payer that starts a settlement alone from the empty state and then takes real code voids the newer co-signed state. Neither amended rule helps: only the payer's own code can vouch, not the receiver's; warming it only lowers the price.

## Evidence

- [intendSettle](https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code) needs ECDSA signatures that recover to both peers for any non-empty state.
- [confirmSettle](https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code) pays the stored balances from the channel wallet (about 383 ETH) after the deadline with no signature.

## Reviewer notes

### Mechanism

This address is the CelerLedger itself (owner, wallet and pool answer here); it runs the LedgerOperation library (0x0d0c1e10fff4b19802bf74c535bcb82e48d54a08) by delegatecall, in its own storage. intendSettle (lines 2356-2438) accepts a state with seqNum 0 on one peer's signature (lines 2405-2411) and any other state only through _checkCoSignatures (lines 1589-1614), which recovers both signatures with ECDSA and requires them to equal the two stored peer addresses. A newer state during the dispute window must pass the same check. confirmSettle (lines 2467-2514) pays the stored balances after settleFinalizedTime with no signature. So a payer that starts a settlement from an old or empty state and then moves its account to real code makes the receiver's newer co-signed state fail under EIP-8151, and the old balances are paid. The ledger is not a proxy; its owner only sets balance limits. Deposits are held in the CelerWallet the ledger names.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: That this address is only the LedgerOperation library: it is the CelerLedger (owner() and getCelerWallet() answer here) and links the library at 0x0d0c1e10fff4b19802bf74c535bcb82e48d54a08, which runs in this address's storage.
- Ruled out: An ERC-1271 path for peers with code: _checkCoSignatures and _checkSingleSignature have none (lines 1569-1614).
- Ruled out: The payer taking back the receiver's transfers without migrating: a newer co-signed state overrides its settlement within the dispute window (lines 2384-2400).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
