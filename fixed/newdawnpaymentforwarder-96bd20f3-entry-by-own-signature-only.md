---
id: newdawnpaymentforwarder-96bd20f3-entry-by-own-signature-only
format: 2
title: Holders whose accounts take real code can no longer post offers here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a holder moves its account to real code: it can then neither post an offer nor have
  one accepted.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  name: NewDawnPaymentForwarder
  code: bytecode
  code_url: https://etherscan.io/address/0x96bd20f3206de8a1c138b245e203000ae7e972db#code
  copies: 1
  upgradeable: 'no'
  admin: '0xddcc87f1d5801ba46dee90932fb83509d5c9947c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Post an offer and have it accepted before moving your account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: clone-code
  code: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  is: contract
  bytes: 43
  says: this address holds 43 bytes of code, a forwarder rather than the implementation
  for:
  - notes
- id: clone-forwards
  bytecode: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  has: 363d3d373d3d3d363d71b77fb305b97d405dd7a25759d3f4a0b3b3f95af43d82803e903d91602957fd5bf3
  says: the code copies calldata, delegatecalls 0x0000b77f with GAS and returns its answer
  for:
  - evidence-1
  - upgradeable
- id: clone-trading
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: tradingToggle()(bool)
  is: true
  says: trading is on at this address, so the offer functions are open
  for:
  - evidence-3
  - what
- id: clone-admin
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: admin()(address)
  is: '0xddcc87f1d5801ba46dee90932fb83509d5c9947c'
  says: 'this address was set up: it has an admin'
  for:
  - notes
- id: src-direct
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 188
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == msg.sender, "Signer not transaction sender");
  says: makeDirectOffer requires the recovered signer to be the caller
  for:
  - evidence-1
  - justification
  - what
- id: src-global
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 207
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == msg.sender, "Invalid signature!");
  says: makeGlobalOffer requires the recovered signer to be the caller too
  for:
  - what
- id: src-ecrecover
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 111
  has: address signer = ecrecover(hash, v, r, s);
  says: every signature is recovered with ecrecover, the ECDSA precompile
  for:
  - what
- id: no-1271
  selector: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the code, so no account is asked to check its own signature
  for:
  - notes
- id: call-self
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: makeDirectOffer(uint256,uint256,address,bytes)()
  args:
  - 1
  - 2
  - '0x0000000000000000000000000000000000000001'
  - '0x0849ce95dba4f791526a3b499cbd7e676f2a25d634ba0d3d2ae8d7241b02b2af639b06db7b25c32843d5644624acda6ba317890d4301eece347e1c624a020fe91c'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: Invalid Eth Amount
  says: the signer's own call passes the signature check and stops at the value check
  for:
  - evidence-1
  - what
- id: call-other
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: makeDirectOffer(uint256,uint256,address,bytes)()
  args:
  - 1
  - 2
  - '0x0000000000000000000000000000000000000001'
  - '0x0849ce95dba4f791526a3b499cbd7e676f2a25d634ba0d3d2ae8d7241b02b2af639b06db7b25c32843d5644624acda6ba317890d4301eece347e1c624a020fe91c'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  reverts_with: Signer not transaction sender
  says: the same signature sent by another account is refused at the signature check
  for:
  - evidence-1
  - what
- id: src-accept
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 197
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == from, "Signer is not the from address");
  says: acceptDirectOffer requires the poster's signature, not the caller's own
  for:
  - action
  - evidence-2
  - justification
  - what
- id: call-accept
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: acceptDirectOffer(uint256,uint256,address,bytes)()
  args:
  - 1
  - 2
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x59cb7389bfb5381472a7b640ac087ffc3f384a0cb372d63c2ae40833e1de1f741c38de5b1f414bf6a90ce809cd81fd18bd09a64b8e6c9d0eae6544363a43b6f21c'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  reverts_with: Offer not verified!
  says: another account's call passes the signature check with the poster's signature
  for:
  - evidence-2
  - what
- id: cancel-direct
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: cancelAllActiveOfferes()()
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: []
  says: cancelling all offers is a direct call, with no signature
  for:
  - notes
- id: tx-accept
  tx: '0xf3428ad6581b757fce58264c6a82bb543996bdb784a84ee808257b70451e7bfa'
  to: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  ok: true
  says: a real call to this address succeeded in block 26,382,561
  for:
  - evidence-3
- id: upg-slot
  storage: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'no stored implementation slot: the delegatecall target is fixed in the code'
  for:
  - upgradeable
- id: upg-to
  selector: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: impl-unset
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself was never set up, so this clone is the address in use
  for:
  - notes
- id: impl-treasury
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: treasury()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's treasury is unset too, so it was never initialized
  for:
  - notes
- id: impl-trading
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: tradingToggle()(bool)
  is: false
  says: the implementation's own trading is off, so its offer functions are closed
  for:
  - notes
- id: impl-prices
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: returnPrices()(uint256,uint256,uint256,uint256)
  is:
  - 0
  - 0
  - 0
  - 0
  says: the implementation's four prices are zero, as on a contract never set up
  for:
  - notes
- id: src-name
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 134
  has: contract NewDawnPaymentForwarder {
  says: the verified source of the code that runs names the contract NewDawnPaymentForwarder
  for:
  - name
- id: spec-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: ecrecover returns nothing for an account with real code'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-96bd20f3-e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The clone is in use: its admin and treasury are set, trading is on, and a real acceptDirectOffer
    succeeded. Posting an offer needs the caller''s own ECDSA signature, so a holder whose account takes real code
    can neither post an offer nor have one accepted; cancelAllActiveOfferes bumps the poster''s nonce, so an offer
    can be voided without migrating, which keeps this a notice rather than a re-checked signature. INFORMATIONAL,
    PQ-21. Candidate: the clone''s 43 bytes are unverified, so the card rests on the implementation''s source and
    the clone''s state. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone delegates every call to 0x0000b77f, whose verified source recovers the caller's own signature in makeDirectOffer and makeGlobalOffer and the poster's signature in acceptDirectOffer and acceptGlobalOffer, with ecrecover and no ERC-1271 selector; the implementation itself was never set up, the clone has an admin and trading is on, and a real call to it succeeded. A holder whose account takes real code loses the posting path and the acceptance of offers it posted earlier, which is what the card says."
  claims: "46433c7c0c8499a8c7d8e502f0ee52e0b8276dd1a52770e95e3ac7692465d56d"
related: []
---

## What happens

Trading is on here. Posting an offer needs the caller's own ECDSA signature, so a holder whose account takes real code can no longer post; an EIP-7702 delegation still recovers. Accepting an offer needs the poster's signature, so one it posted before moving to real code can no longer be accepted.

## Evidence

- [makeDirectOffer](https://etherscan.io/address/0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9#code), the code this address forwards to, recovers the caller's signature and requires it to be the caller.
- [acceptDirectOffer](https://etherscan.io/address/0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9#code) requires the poster's signature; another account's call passes that check.
- [A call to this address in block 26,382,561](https://etherscan.io/tx/0xf3428ad6581b757fce58264c6a82bb543996bdb784a84ee808257b70451e7bfa) succeeded, so it is the address in use.

## Reviewer notes

### Mechanism

This address holds 43 bytes: PUSH18 of 0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9, DELEGATECALL and a revert fallback, so every call runs NewDawnPaymentForwarder's code on this address's storage. makeDirectOffer (line 186) hashes (txnId, nftId, to, userNonce[msg.sender]) into an Ethereum-signed message and requires ECDSA.recover(...) == msg.sender (line 188); makeGlobalOffer does the same at line 207. Both then require the price, set verifiedOffer true and forward the value to the treasury. acceptDirectOffer (line 197) and acceptGlobalOffer (line 216) require the recovered address to be the from argument, the poster, not the caller, so an acceptor needs no signature of its own. The only check is ecrecover (line 111), and no ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing when the recovered address has real code, so a poster whose account takes real code fails at line 188 or 207, and an offer it posted earlier can no longer be accepted at line 197 or 216. cancelAllActiveOfferes (line 229) bumps the caller's nonce by a direct call, voiding its offers without a signature. The clone's target is fixed in its code and the code has no upgrade function, so only new code changes this.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector is absent from the code and every signature goes through ecrecover (line 111), so an account is never asked to check its own signature.
- Ruled out: a direct call that posts an offer: the only writes of verifiedOffer[...] = true are lines 190 and 209, each after the caller's own signature is required.
- Ruled out: cancelling as a lost right: cancelAllActiveOfferes bumps the caller's nonce with no signature, and getHashDirect (line 308) signs the nonce, so that voids earlier offers.
- Ruled out: the admin: the onlyAdmin functions (lines 235-286) change the admin, treasury, trading and prices; none changes how a signature is checked, so no setting reopens entry.
- Ruled out: a signature another party already acted on: the acceptor presents the poster's signature in the call that uses it, and the poster can void its offers without migrating.
- Ruled out: a fixed gas amount on the recovery: ecrecover forwards all remaining gas, and the 3,000-gas call at line 303 is the treasury payment; a sender's gas limit is this address's other row.
- Ruled out: the implementation 0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9 as the address in use: it was never set up (admin and treasury zero, trading off, prices zero); this clone is the address in use.
- Ruled out: the test accounts of the signature checks hold an EIP-7702 delegation at the block, which EIP-8151 still recovers; the change itself rests on the specification.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
