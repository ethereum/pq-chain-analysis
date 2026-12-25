---
id: contract-d1b1c2c1-fixed-signer
format: 2
title: Bid escrow payouts wait on the operator's fixed signer key vouching
status: candidate
severity: CRITICAL
justification: "If the signing key's account takes real code, bidders' ETH locks for good: nothing can replace the key."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code
  copies: 1
  admin: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  upgradeable: "no"
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Sign cancelBid or claimBid for every open bid before the fixed signer account takes code that does not
  vouch.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  has: 5190507351d87492c2fef5a0edf6e23208d9a02c61b0d08b
  says: the recovered address is loaded and compared with the fixed constant
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  has: 59578063715018a6146101175780638da5cb5b1461012e578063912f6e3614610159578063f1706a9214610175578063f2fde38b1461019157610086565b8063152424631461008b5780634835df99146100b657806351ae257c146100d257806369fe0e2d146100ee575b600080fd
  says: 'the dispatcher lists nine selectors: the Ownable pair, the fee setter and the bid functions among them;
    none sets the signer'
  for:
  - justification
  - what
- id: cancel
  selector: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: cancelBid(uint64,bytes32,bytes32,uint8)
  says: cancelBid takes a signature
  for:
  - action
  - what
- id: claim
  selector: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: claimBid(uint64,bytes32,bytes32,uint8)
  says: claimBid takes a signature
  for:
  - action
  - what
- id: owner
  call: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: owner()(address)
  is: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  says: the owner is the same key
  for:
  - action
  - justification
  - what
- id: signer
  code: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: empty
  says: the signer has no code today
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  is: '8016613176194833'
  says: the escrow holds about 0.008 ETH
  for:
  - what
- id: deposit
  bytecode: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  has: '3481600101819055'
  says: 'the ETH sent with a bid (CALLVALUE) is added to that bid''s stored amount: the balance is bidders'' deposits'
  for:
  - whose
- id: no-upgradeto
  selector: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d1b1c2c1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the escrowed ETH is bidders'' deposits (payable makeBid/upBid store msg.value per bid);
    the card should say users'' funds (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bid escrow (about 0.008 ETH of bidders'' deposits): bids leave only through cancelBid
    or claimBid with a signature from one address fixed in the code (also the owner, no code); payouts forward all
    gas. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected that whose is the bidders''; the reader set
    it with a bytecode check. Candidate: which bids are open needs the bid logs.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked the claims against the node re-runs in brief.md, all ok: the bytecode embeds the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b in a recovered-address comparison, the nine-selector dispatcher holds only the bid functions, the Ownable pair and the fee setter with no signer setter and no withdraw or rescue selector, owner() returns the same key, that key has no code, and the bal check re-verified the about-0.008-ETH figure stated in the what, with CALLVALUE shown added to the bids' stored amounts so the balance is bidders' deposits. The unfixed: third-party reading holds: bidders lose, the fixed signer's account (also the owner) is the only one that could vouch, and being a code constant on a non-proxy with no setter, no user can revive the check."
  claims: "470e4bf16bdf420b9a129808005c07f242a0d21258fb4b6c824aaa58ac7cdc19"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: bidders lose, and nothing replaces the key or the code. The checks were re-read at the card's block."
  claims: "7037f4fa98db38e3a378c7ddf5c8aca58f80753b47277deb68a97239b7ded174"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: bidders' ETH locks for good; the fixed signer is also the owner, with no setter and no upgrade."
  claims: "7037f4fa98db38e3a378c7ddf5c8aca58f80753b47277deb68a97239b7ded174"
related: []
---

## What happens

This bid escrow holds about 0.008 ETH and pays it out through cancelBid and claimBid, which require a signature recovered to one address fixed in the code. That address is also the owner; the bidders cannot make its account vouch once it takes code that does not.

## Evidence

- The [contract code](https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. At pc 0xe30 a STATICCALL (all gas) to the precompile recovers an address, which is compared (EQ) with PUSH20 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b at 0xe4e. The three value CALLs forward all gas: 0x4cd sends a bid's stored amount to the caller, 0xade sends the caller the amount less a fee, 0xb9c sends the fee to the same constant address. Selectors: makeBid, upBid, cancelBid, claimBid, setFee, owner, transferOwnership, renounceOwnership, feep; no withdraw or rescue. The owner functions write the owner and the fee only. owner() returns the same address, an account with no code and nonce 65. Not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a 2,300-gas payout: all three CALLs pass GAS, so recipients need not accept a 2,300-gas transfer.
- Ruled out: an owner rescue: no selector beyond the nine listed; owner functions set fee and owner only, and none writes the signer constant, so the bidders cannot revive the check and this stays unfixed: third-party.

### Questions

- Which bids are open at block 26,438,999: the bid events (topics 0x5490faf8f3fade1fe6ae0c690f702dea4ad6adb122b7a1abaa94f0b06bf46afd, 0x16cf607719589521944f66bf6186ef4ca4872ae1298bd3b364dfc686eafeac5b and the bid-creation event) from this address need reading.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25): bidders lose, and nothing replaces the key or the code.
