---
id: zomta-b92600ed-rotate-signer-before-migrating
format: 2
title: ZOMTA owner must replace its mint signing key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop once the owner's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb92600ed251da28f858bd720f52acb10e3829550'
  name: ZOMTA
  code: verified
  code_url: https://etherscan.io/address/0xb92600ed251da28f858bd720f52acb10e3829550#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to replace the owner key before that account takes real code.
evidence_level: source
checks:
- id: sign-hash
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 956
  has: bytes32 hash = keccak256(abi.encodePacked(this, caller, tokenURI, sign.nonce));
  says: the signed message binds this contract, the caller, the URI and the nonce
  for:
  - evidence-1
  - what
- id: verify-sign
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 957
  has: require(owner == ecrecover(keccak256(abi.encodePacked(
  says: verifySign recovers the signed hash with ecrecover and requires it to equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint-verify
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 963
  has: verifySign(uri, msg.sender, sign);
  says: mint checks the owner's signature over msg.sender before minting
  for:
  - what
- id: mint-item
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 964
  has: _mint(msg.sender, tokenCounter, supply, uri, fee);
  says: mint then creates the item for the caller
  for:
  - what
- id: rotate-fn
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 940
  has: function transferOwnership(address newOwner) public onlyOwner returns(bool){
  says: transferOwnership, guarded by onlyOwner, changes the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 943
  has: owner = newOwner;
  says: transferOwnership stores the new owner address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 933
  has: 'require(owner == msg.sender, "Ownable: caller is not the owner");'
  says: only the current owner passes the onlyOwner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-base-uri
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 968
  has: function setBaseURI(string memory _baseURI) public onlyOwner{
  says: the owner can reconfigure the base URI with setBaseURI
  for:
  - admin
- id: owner-slot
  storage: '0xb92600ed251da28f858bd720f52acb10e3829550'
  slot: 14
  is: '0x00000000000000000000000085bdbdbdbeffb365c97f03b328fd4f68a0fc1581'
  says: the stored owner at slot 14 is 0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581
  for:
  - action
  - admin
  - evidence-1
  - evidence-3
  - what
- id: owner-code
  code: '0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581'
  is: empty
  says: the stored owner account has no real code at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: owner-call
  call: '0xb92600ed251da28f858bd720f52acb10e3829550'
  fn: transferOwnership(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581'
  is: true
  says: the stored owner can call transferOwnership at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: owner-denied
  call: '0xb92600ed251da28f858bd720f52acb10e3829550'
  fn: transferOwnership(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot call transferOwnership
  for:
  - action
  - evidence-2
- id: counter
  storage: '0xb92600ed251da28f858bd720f52acb10e3829550'
  slot: 13
  is: 1
  says: tokenCounter is 1 at the block
  for:
  - evidence-3
  - what
- id: counter-init
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 475
  has: uint256 tokenCounter = 1;
  says: tokenCounter starts at 1
  for:
  - evidence-3
  - what
- id: mint-inc
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 965
  has: tokenCounter = tokenCounter + 1;
  says: mint increments tokenCounter
  for:
  - evidence-3
  - what
- id: proxy-mint
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 838
  has: 'require(msg.sender == transferProxy,"ERC1155: caller is not Approved");'
  says: mintAndTransfer is callable only by transferProxy
  for:
  - notes
- id: proxy-inc
  source: '0xb92600ed251da28f858bd720f52acb10e3829550'
  file: ZOMTA.sol
  line: 843
  has: tokenCounter += 1;
  says: mintAndTransfer also increments tokenCounter
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xb92600ed251da28f858bd720f52acb10e3829550'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb92600ed251da28f858bd720f52acb10e3829550'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b92600ed, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): the stored signing owner''s ECDSA signature
    authorises mints; if that account takes real code its signatures stop recovering, and the owner can call transferOwnership
    first. At block 26,438,999 the owner is set with no code and transferOwnership succeeds from it and reverts
    from another address; no ERC-1271 selector is in the bytecode; the path is live and no mint has run yet. Fix:
    transfer ownership before that account takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign requires owner == ecrecover(...); owner set and live, transferOwnership is onlyOwner and succeeds from owner, no ERC-1271, no mint yet"
  claims: "88fcb7b1686033b78880e5a2f7982106917c0ffb345237f9e451c9162d6a6b3b"
related: []
---

## What happens

ZOMTA mints items when the stored owner signs the caller, URI and nonce. If the owner's account takes real code, ecrecover returns nothing and mint reverts; an EIP-7702 delegation still works. The owner is set and the path is live; no mint has run yet, and the owner can call transferOwnership first.

## Evidence

- [verifySign](https://etherscan.io/address/0xb92600ed251da28f858bd720f52acb10e3829550#code) recovers the mint signature with ecrecover and compares it with the stored owner.
- [transferOwnership](https://etherscan.io/address/0xb92600ed251da28f858bd720f52acb10e3829550#code) lets the current owner replace the owner address.
- [The owner account](https://etherscan.io/address/0x85BDBdbDbeFFb365c97F03B328FD4F68A0FC1581) has no real code at the block; no mint has run yet.

## Reviewer notes

### Mechanism

ZOMTA is an ERC-1155 token. verifySign (ZOMTA.sol 955-958) hashes keccak256(abi.encodePacked(this, caller, tokenURI, sign.nonce)) with the Ethereum signed message prefix, recovers it with ecrecover and requires the result to equal the stored owner (slot 14, ZOMTA's own owner; the base ERC1155 owner at slot 12 is private and only read by contractOwner()). mint (960-966) calls verifySign with msg.sender and mints tokenCounter to msg.sender. The constructor sets owner to msg.sender; onlyOwner (932-935) guards transferOwnership (940-945), which writes owner = newOwner (943), and setBaseURI. At the block slot 14 holds 0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581, an account with empty code and nonce 16, so the signed path is live; tokenCounter is 1 (initial value, line 475), and its writers are mint (965) and mintAndTransfer (843), so no mint has run. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the require fails and mint reverts; an EIP-7702 delegation still recovers. The owner can call transferOwnership first (eth_call from the owner returns true; from another address it reverts).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: read all 979 lines of the verified source; the single ecrecover is verifySign line 957, compared with the stored owner; bytecode checks show neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is present.
- Ruled out: Direct path without a signature: mint requires verifySign (line 963); mintAndTransfer (837-844) is callable only by transferProxy and mints without the owner's signature, a separate path for the proxy, not for mint callers.
- Ruled out: Key unset or already a contract: slot 14 holds 0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581, code empty at the block, nonce 16; transferOwnership from that address returns true.
- Ruled out: Path closed for good: mint is public and requires only an unused nonce and the owner's signature; no pause, cap or window guards it.
- Ruled out: Setter does not rotate: transferOwnership writes owner = newOwner (line 943), and onlyOwner (line 933) restricts it to the current owner; the owner call succeeds at the block and another address reverts.
- Ruled out: Other copies: this address runs its own verified code and is not a proxy; the runs table shows no proxy, delegate or copy running it at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
