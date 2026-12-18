---
id: contract-c5a4a70e-signature-rechecked
format: 2
title: Court accusations fail if a backer's receipt signer takes real code
status: confirmed
severity: LOW
justification: A signer with real code voids the receipts buyers hold; the proxy's admin can upgrade it.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1#code
  proxy_of: "0x6aa26377d3595532b9b05a006c96e7785027f1ef"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the court to check a backer whose account has real code through ERC-1271, before backers migrate.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006aa26377d3595532b9b05a006c96e7785027f1ef'
  says: the proxy's EIP-1967 slot names the implementation 0x6aa26377
  for: [what]
- id: accuse-sel
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '632d60b07d14611bfd57'
  says: the dispatcher sends selector 0x2d60b07d to the accuse routine at pc 7165
  for: [what]
- id: buyer-only
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '916001600160a01b03611c78613248565b16330361306857'
  says: the caller is compared with the first receipt's word 0, cleaned to an address
  for: [what]
- id: buyer-msg
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '436f7572743a206f6e6c79207468652072656365697074277320627579657220'
  says: "the code carries the revert reason \"Court: only the receipt's buyer accuses\""
  for: [what]
- id: recover
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411615777579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: the signer is recovered with a STATICCALL to address 1 (ecrecover), s bound checked, all gas forwarded
  for: [what, evidence-1, notes]
- id: nonzero
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '5b5090916001600160a01b038116915081151580612fee575b80612fdb575b15612f8a57'
  says: after the second recovery the signers are tested for non-zero and the result decides a revert at pc 12170
  for: [what, evidence-1]
- id: distinct
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '5b506001600160a01b038316821415611d42565b506001600160a01b0383161515611d3c56'
  says: the two recovered addresses are tested to be different, and the second non-zero
  for: [what, evidence-1]
- id: two-msg
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '436f7572743a2074776f206261636b65727327207369676e6564207265636569'
  says: "the revert reason for that test starts \"Court: two backers' signed recei(pts)\""
  for: [what, evidence-1]
- id: same-piece
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '436f7572743a206e6f74207468652073616d65207069656365'
  says: "the receipts must be of the same piece (\"Court: not the same piece\")"
  for: [what]
- id: agree-msg
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '436f7572743a20746865207265636569707473206167726565'
  says: "equal receipts are refused (\"Court: the receipts agree\")"
  for: [what]
- id: no-1271
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [evidence-2, justification, action]
- id: no-1271-shift
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [evidence-2, justification, action]
- id: case-counter
  storage: '0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1'
  slot: '0x1'
  is: 0
  says: slot 1, the case counter that an accusation raises, reads 0
  for: [what]
- id: escrow-hash
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '633f1212a360e21b'
  says: the code builds selector 0xfc484a8c (0x3f1212a3 shifted left by two bits), called on the escrow before each recovery
  for: [notes]
- id: escrow-immutable
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '7f000000000000000000000000bbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  says: the escrow 0xbbe96e35 is an immutable of the code
  for: [notes]
- id: escrow-impl
  storage: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  says: the escrow is a proxy of 0x3ddd2e1f
  for: [notes]
- id: escrow-name
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: '44696e65457363726f77'
  says: the escrow's code carries the name DineEscrow
  for: [notes]
- id: escrow-court-only
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: '457363726f773a206e6f742074686520636f757274'
  says: "the escrow's code carries the revert reason \"Escrow: not the court\""
  for: [notes]
- id: escrow-court-addr
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: '7f000000000000000000000000c5a4a70e55f6d731d743d3b18e27488a9ef443b1'
  says: this contract's address is an immutable of the escrow
  for: [notes]
- id: admin-slot
  storage: '0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the proxy's admin slot names 0x42166ee1, which can upgrade it
  for: [justification, action]
- id: proxy-upgrade
  bytecode: '0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1'
  has: '63278f794360e11b'
  says: the proxy builds the upgradeToAndCall selector (0x278f7943 shifted left by one bit) for its admin
  for: [justification, action]
- id: key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b
  for: [justification, action]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [justification]
- id: key-nonce
  nonce: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: 0
  says: that key has sent no transaction, so it is presumed live
  for: [justification]
- id: announce-key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c5a4a70e55f6d731d743d3b18e27488a9ef443b100000000000000000000000000000000000000000000000000000000000000010000000000000000000000006aa26377d3595532b9b05a006c96e7785027f1ef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: '0x767effa4b32f7fad3e26d2d618c6895ab6f69b5b9573fb087965c34d1e5ab434'
  says: the key can announce an upgrade of this proxy (announce, 0xecec5a55)
  for: [justification, action]
- id: announce-other
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c5a4a70e55f6d731d743d3b18e27488a9ef443b100000000000000000000000000000000000000000000000000000000000000010000000000000000000000006aa26377d3595532b9b05a006c96e7785027f1ef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: any other caller is refused with NotKey()
  for: [justification]
- id: delay
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced upgrade waits 12 hours
  for: [notes]
- id: upgrade-call
  bytecode: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  has: '278f7943'
  says: the admin contract builds the proxy's upgradeToAndCall selector (0x278f7943 shifted left by one bit)
  for: [justification, notes]
- id: not-ended
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: ended()(bool)
  is: false
  says: the admin contract's upgrade right has not ended
  for: [justification]
- id: escrow-admin
  bytecode: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  has: '7f00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the escrow proxy has the same admin, so one key can upgrade the Court and the escrow
  for: [notes]
- id: escrow-disputes
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  fn: disputeCount()(uint256)
  is: 0
  says: the escrow has opened no dispute
  for: [what, notes]
- id: escrow-wired
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  fn: wired()(bool)
  is: true
  says: the escrow is wired, so the accuse path is not closed by setup
  for: [notes]
- id: court-dine
  bytecode: '0x6aa26377d3595532b9b05a006c96e7785027f1ef'
  has: '7f000000000000000000000000e1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  says: the Court's code embeds the token 0xe1ee4f0b
  for: [notes]
- id: escrow-dine
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: '7f000000000000000000000000e1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  says: so does the escrow's code
  for: [notes]
- id: dine-symbol
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: symbol()(string)
  is: DINE
  says: that token is DINE
  for: [notes]
- id: dine-supply
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: totalSupply()(uint256)
  is: 0
  says: DINE has no supply at the block
  for: [notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recover, nonzero and distinct checks show two ecrecover-only signers with no ERC-1271; case-counter and escrow-disputes show no case open; the live admin key can upgrade"
  claims: "cbba56ea540b8d6516c9641ac732b6252d7d1c582c2f6221ef8e7ecc0323ef03"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accuse needs the buyer as caller and two non-zero distinct recovered backers with all gas forwarded (buyer-only, recover, distinct); the backer gains when it fails"
  claims: "ca928703ad938aef57be7ee2af78d12e4436ecc33e0d3f27054a403839e8eda9"
related: []
---

## What happens

A buyer accuses two backers here whose signed receipts for one piece disagree. A backer whose account takes real code can no longer be accused. Neither amended rule helps: only the backer's own code could vouch, which the buyer cannot force, and warming it changes only the price.

## Evidence

- [The accuse function](https://etherscan.io/address/0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1#code) recovers both receipt signatures with ecrecover and reverts unless the two signers are non-zero and different.
- [The same code](https://etherscan.io/address/0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1#code) has no ERC-1271 selector, so a signer with real code cannot be checked another way.

## Reviewer notes

### Mechanism

The proxy delegates to the unverified implementation 0x6aa26377 (EIP-1967 slot). Numbers below are pcs of that code. The dispatcher sends 0x2d60b07d (pc 84) to 7165. Calldata: two receipts of 15 words, each followed by the offset of its 65-byte signature. The caller must be word 0 of the first receipt, the buyer (7289-7295). For each receipt the code asks the immutable escrow 0xbbe96e35 for a digest (0xfc484a8c, pcs 7375 and 7437) and recovers it with an OpenZeppelin-style routine: one STATICCALL to address 1 with all gas (22352), memory word 0 zeroed before it. The only tests on the two recovered addresses are non-zero and different (7473-7495, 12251-12287; revert at 12170); there is no ERC-1271 selector. The receipts must agree on words 2, 3, 4, 5, 7 and 13 and differ on word 14. The signers then act as the backers: the escrow is read with 0x1cd62e74 (buyer, signer, word 3; 8251, 8463), is sent 0x1315229b (8623, 8683), which only this contract may call and which records a dispute per backer, and the case stores them as its two accused (8946, 8992). The counter (slot 1) rises at 8714. With real code at a signer the precompile returns nothing, the word stays 0 and the call reverts at 12170 before a case opens.

### Checks

- Header facts at block 26,590,000; row 484 of task 561, issue unknown, decided from the code.
- Read by disassembly and a stack trace of the success path; the bytes checks pin its sequences.
- Ruled out: a stored signer or a calldata address compared with the recovered ones (every condition on the path was listed); an ERC-1271 or code-size path before the recovery; a fixed gas amount (all gas is forwarded, so not PQ-14).
- The admin key 0x594aa03b has no code and has sent no transaction, so it is presumed live.
- Impact: liveness. A migrated backer's receipts revert before a case opens, so the accusation is lost for it. The Court and the escrow embed one token, DINE, with no supply at the block, and no case or dispute is open, so nothing can be paid yet. Whose stays empty: $0 held. What an upheld case pays was not traced, and no field rests on it.
- Action: one admin key upgrades the Court and the escrow, so either can take the ERC-1271 check.

### History

- 2026-12-11: judged from the runtime bytecode at block 26,590,000 (task #561); pattern by "Choosing between patterns" step 2: buyers hold the backers' signatures, which are checked later on chain.
- 2026-12-11: read by skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373 (task #1706): no case or dispute at the block (activity question answered); the payout question narrowed to DINE and the escrow library's token; stays a candidate.
- 2026-12-13: checked by skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92 (task #2432): facts re-read; impact set, action reworded; both questions closed; LOW kept; confirmed.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
