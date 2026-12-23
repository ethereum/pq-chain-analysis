---
id: crumliasbakery-7e797cae-signed-shortcut-lost
format: 2
title: Crumliasbakery meta-transactions stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; the direct call keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  name: Crumliasbakery
  code: verified
  code_url: https://etherscan.io/address/0x7e797cae18fcaf8af4593433add69732fd185d58#code
  copies: 2
  family: 7f8e3fc9c4369766cef81c5942ad1837
  upgradeable: 'no'
  admin: '0x6da0da6ad472b35deec827f5ba6e8963fb98a742'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell users to call the contract directly instead of through the relay before moving the signing account
  to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  is: contract
  bytes: 13125
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: relay-fn
  selector: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the meta-transaction relay
  for:
  - what
- id: relay-verify
  source: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  file: home/diplay/pechenki/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-recover
  source: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  file: home/diplay/pechenki/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay-runs
  source: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  file: home/diplay/pechenki/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay then runs the call on this contract with the user as its sender
  for:
  - what
- id: direct
  source: '0x7e797cae18fcaf8af4593433add69732fd185d58'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 111
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve reads _msgSender(), so the holder can approve directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e797cae, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: claim cannot be relayed, so it is not the act the relay runs and not the ''same act''
    the card says needs no signature. The relay calls address(this), so inside it msg.sender is the contract; claim()
    reads msg.sender (line 359 howManyFreeTokens(), line 132 _mintToken), _balances[the contract] is 0, and a relayed
    claim reverts ''Function call not successful'' even when the signing user has 5 claimable tokens, while that
    user''s direct claim succeeds. The card should name an act the relay d (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Crumliasbakery is an ERC-721 with a NativeMetaTransaction relay: executeMetaTransaction rebuilds
    the EIP-712 meta-transaction from the user nonce, requires verify(userAddress,...) which recovers with ecrecover
    and requires the signer to equal the user, then runs the call on this contract with the user appended as sender;
    approve reads _msgSender(), so a holder approves directly with no signature. PQ-19, INFORMATIONAL (the row was
    LOW): a user whose account takes real code loses the relay, and a direct call keeps working, so nothing is locked.
    The refuter objected that the first draft named claim as the direct path, and claim reads msg.sender, which
    the relay''s address(this).call sets to the contract, so a relayed claim reverts; I replaced it with approve
    (ERC721.sol line 111, _msgSender), said in ruled_out that only _msgSender functions can run through the relay,
    removed the unbacked ''a delegation keeps working'' clause, and rewrote the action to tell the team to tell
    users to call directly. The refuter''s executed probes (relayed claim reverts, direct claim succeeds) stand
    in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers with ecrecover and requires the signer to be the user (NativeMetaTransaction.sol:47,99), approve reads _msgSender (ERC721.sol:111), and a real signature ran the relay at the block."
  claims: "1fd8705f6885b367fa3aeab458c27b6dc16640508b9fa10a9332a18ee644c70b"
related: []
---

## What happens

Crumliasbakery runs a call for a user when the user signs it, and the user can also call it directly. The relay recovers the signature and requires it to equal the user in the call. A user whose account takes real code loses the relay; calling the contract directly keeps working.

## Evidence

- The [relay](https://etherscan.io/address/0x7e797cae18fcaf8af4593433add69732fd185d58#code) recovers the signature with ecrecover and requires the signer to be the user named in the call.
- [approve](https://etherscan.io/address/0x7e797cae18fcaf8af4593433add69732fd185d58#code) reads _msgSender(), so a holder approves directly with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (home/diplay/pechenki/contracts/common/meta-transactions/NativeMetaTransaction.sol, line 33) builds the EIP-712 meta-transaction from the user nonce and the call data, requires verify(userAddress, ...) (line 47), which recovers the signer with ecrecover (line 99) and requires it to equal the user, then runs the call on this contract with the user appended as its sender (line 61). claim (127) acts for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the relay compares the recovered address with the user argument and never asks the account.
- Ruled out: A signature another party holds and the contract checks later: the relay recovers and spends the signature in the same call, advancing the user nonce.
- Ruled out: A relayed call that the direct path cannot replace: the relay appends the user to the call, so only functions reading _msgSender() can run through it; approve is one of them, and a user who wants another function calls it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
