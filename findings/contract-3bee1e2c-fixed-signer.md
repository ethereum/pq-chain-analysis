---
id: contract-3bee1e2c-fixed-signer
format: 2
title: Red packet claims stop if a packet's fixed signer takes real code
status: confirmed
severity: HIGH
justification: "What a creator put in a packet comes back only by the signer: signed claims, or a refund only that key can send."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bee1e2c80410fe818528572975b97d5356cd19e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Before a packet's signer takes real code, have that signer refund the packet to its creator, who can reopen
  it with another signer.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 6112168660800151828761226f565b61124c576040517f815e1d64
  says: the claim passes the packet's signer field to the signature check and reverts with InvalidSigner when it
    fails
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 61228982856125aa565b6001600160a01b0387811691161492
  says: the check recovers the signer with ECDSA and compares it with the expected address
  for:
  - evidence-1
  - what
- id: create
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 8a6001600160a01b031681526020018663ffffffff
  says: opening a packet stores a signer address taken from the caller's arguments
  for:
  - action
  - justification
  - what
- id: creator
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 80336001600160a01b03168152
  says: opening a packet records the caller as its creator
  for:
  - what
- id: no1271
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - evidence-2
  - what
- id: terminated
  call: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  fn: terminated()(bool)
  is: false
  says: the contract is not shut down
  for:
  - action
  - evidence-2
- id: refund-entry
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 610d6d56
  says: the refund entry (selector 0xa12d00f2) jumps to its body
  for:
  - action
- id: refund-signer
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 9081166080830181905274010000000000000000000000000000000000000000820463ffffffff1660a0840152780100000000000000000000000000000000000000000000000090910467ffffffffffffffff1660c08301523314610e9457
  says: the refund continues only when the caller equals the packet's signer field (offset 0x80), with no time check
  for:
  - action
- id: refund-to-creator
  bytecode: '0x3bee1e2c80410fe818528572975b97d5356cd19e'
  has: 61205e826020015183600001518361
  says: the refund sends what is left in the packet's token to the packet's creator
  for:
  - whose
  - action
- id: "who-sends"
  tx: "0xe938e6017ecfaf548fd8c8b916ea5313b298357a1d54c082469f52b360a9a187"
  to: "0x3bee1e2c80410fe818528572975b97d5356cd19e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bee1e2c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To fixed-signer, INFORMATIONAL PQ-17: each red packet''s signer is set at creation and nothing changes
    it; the signer can refund to the creator, who can reopen with another signer. The refuter asked for an action;
    the author found the signer, not the creator, refunds (simulated), and a second refuter and verify_card accepted
    it.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode settles it: claim 0x1212 compares ecrecover with packet field 0x80 set from create args; refund needs CALLER==signer and pays creator (eth_call: signer ok, creator reverts)"
  claims: "c509d86d68b28c09076862c0baa315780e7589c035c1de159cebcb7a2e74cae6"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithSignature needs the packet's stored signer, the contract is not terminated, and refund compares the caller with the signer field and sends the rest to the creator."
  claims: "6cc3a27deb16fc784ef25a800a1c56b816740abd0d6bc8a75248d0dc6d0776f9"
related: []
---

## What happens

This red packet contract pays claims only on a signature of the signer named when the packet was opened. If that signer's account takes real code, claims stop, and neither claimants nor the packet's creator can make it vouch. The rest goes back to the creator only if that signer chooses to send it.

## Evidence

- The [contract code](https://etherscan.io/address/0x3bee1e2c80410fe818528572975b97d5356cd19e#code) checks the packet's stored signer with ECDSA and reverts with InvalidSigner when the recovered address differs.
- The [code](https://etherscan.io/address/0x3bee1e2c80410fe818528572975b97d5356cd19e#code) has no ERC-1271 call for a signer with code, and the contract is not shut down at the block.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (NAME() returns RED PACKET MANAGER, VERSION() 1.0). Packets live in a mapping at slot 4 as a seven-field struct: creator (CALLER at creation), token, two amounts, signer (a calldata argument of the create function, field 4 low 20 bytes), a uint32 count and a uint64 expiry. Only the create path (0x18d7) writes the signer field; the other SSTOREs write claim counts, nonces, gas balances, whitelist flags, the owner, the terminated flag and the reentrancy guard. claimWithSignature(bytes32,uint256,bytes) checks the contract is not terminated, the packet exists, its signer is non-zero (else InvalidRedPacketType), it has not expired, the signature deadline, and that the nonce is unused; it builds an EIP-712 digest over the packet id, an address, the caller, the amount, the nonce and the deadline, recovers it with OpenZeppelin-style ECDSA (precompile with all gas) and requires it to equal the packet's signer (0x1208-0x123f, InvalidSigner). shutdown() (owner only) sets terminated, which blocks claims. refund (0xa12d00f2, body at 0x0d6d) checks the contract is not terminated, loads the packet and requires the caller to equal the packet's signer field (the copy of field 4 left on the stack is compared with CALLER at 0x0e5d, else InvalidSender), with no time check; it then sends what is left (amount minus claimed) to the packet's creator (field 0) in the packet's token. Opening a packet is gated only by the terminated flag. Amended text: creators and claimants lose what is in the packet and can't make the signer vouch; nothing replaces a packet's signer: unfixed third-party (patterns.md PQ-17). Rated HIGH: only an act of the signer's own choice returns the money, by the same rule as an owner who may pay but doesn't have to (census on #6039).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a refund by the creator, as the refuter read it: refund compares the caller with the packet's signer field, not the creator. An eth_call at block 26438999 with a synthetic packet written by a state override (creator 0xc1…c1, signer 0x5e…5e) reverted InvalidSender (0xddb5de5e) from the creator and succeeded from the signer. A signer with real code can still call refund directly, so nothing is locked.
- Whose money: each packet is what its creator put in. The creator has no function to take it back; refund is the signer's alone, with no deadline.
- Which packets are open at the block is not listed; the contract still holds a few dollars.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: a refund only the signer can choose to send is no way out for the creator (#6039's rule).
