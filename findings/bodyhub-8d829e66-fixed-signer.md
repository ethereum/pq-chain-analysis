---
id: bodyhub-8d829e66-fixed-signer
format: 2
title: BodyHub sale signers cannot be replaced if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "If a sale's signer takes real code, buyers lose that sale and can't make it vouch; nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  name: BodyHub
  code: verified
  code_url: https://etherscan.io/address/0x8d829e6629a7d3e11f00dac30bf686839de56db5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1fd4bd533c223209480e77d65692e1bcd8db4d65'
value:
  usd: 433
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep each of the three sale signer keys in an account without real code; this contract cannot replace them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  file: contracts/BodyHub.sol
  line: 111
  has: return _signerAddress == hash.recover(signature);
  says: the signature is recovered with ECDSA and compared with the sale's signer
  for:
  - evidence-1
  - justification
  - what
- id: signers
  source: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  file: contracts/BodyHub.sol
  lines:
  - 24
  - 26
  has: address private _PublicSigner = 0xF69e9080320eEDC943e9Fe69b3A08cF16151900e;
  says: the three sale signers are private variables set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-s
  source: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  file: contracts/BodyHub.sol
  line: 67
  has: require(matchAddresSigner(hash, signature, _SWhitelistSigner), "DIRECT_MINT_DISALLOWED");
  says: the first whitelist sale requires its signer's signature
  for:
  - what
- id: mint-w
  source: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  file: contracts/BodyHub.sol
  line: 78
  has: require(matchAddresSigner(hash, signature, _WhitelistSigner), "DIRECT_MINT_DISALLOWED");
  says: the whitelist sale requires its signer's signature
  for:
  - what
- id: mint-p
  source: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  file: contracts/BodyHub.sol
  line: 89
  has: require(matchAddresSigner(hash, signature, _PublicSigner), "DIRECT_MINT_DISALLOWED");
  says: the public sale requires its signer's signature
  for:
  - what
- id: withdraw
  source: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  file: contracts/BodyHub.sol
  lines:
  - 125
  - 129
  has: function withdraw(address to) public onlyOwner {
  says: the ETH held is sale proceeds that only the owner withdraws
  for:
  - whose
- id: s1
  storage: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  slot: '0x11'
  is: '0x0000000000000000000000006a389354957955bef004222b3dbf4fab40ace650'
  says: the first whitelist signer in storage is still the deployment value
  for:
  - action
  - justification
  - what
- id: s2
  storage: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  slot: '0x12'
  is: '0x000000000000000000000000ba19eafd7f77eacedd0f0d72a5cbe570dc48472c'
  says: the whitelist signer in storage is still the deployment value
  for:
  - action
  - justification
  - what
- id: s3
  storage: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  slot: '0x13'
  is: '0x000000000000000000000000f69e9080320eedc943e9fe69b3a08cf16151900e'
  says: the public sale signer in storage is still the deployment value
  for:
  - action
  - justification
  - what
- id: open-s
  call: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  fn: _isSWhitelistSaleActive()(bool)
  args: []
  is: true
  says: the first whitelist sale is open
  for:
  - what
- id: open-w
  call: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  fn: _isWhitelistSaleActive()(bool)
  args: []
  is: true
  says: the whitelist sale is open
  for:
  - what
- id: open-p
  call: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  fn: _isSaleActive()(bool)
  args: []
  is: true
  says: the public sale is open
  for:
  - what
- id: supply
  call: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  fn: totalSupply()(uint256)
  args: []
  is: 223
  says: 223 tokens are minted
  for:
  - what
- id: size
  call: '0x8d829e6629a7d3e11f00dac30bf686839de56db5'
  fn: collectionSize()(uint256)
  args: []
  is: 333
  says: the collection holds 333, so 110 can still be minted
  for:
  - what
- id: k1
  code: '0x6a389354957955bef004222b3dbf4fab40ace650'
  is: empty
  says: the first whitelist signer has no code today
  for:
  - justification
- id: k2
  code: '0xba19eafd7f77eacedd0f0d72a5cbe570dc48472c'
  is: empty
  says: the whitelist signer has no code today
  for:
  - justification
- id: k3
  code: '0xf69e9080320eedc943e9fe69b3a08cf16151900e'
  is: empty
  says: the public sale signer has no code today
  for:
  - justification
- id: "who-sends"
  source: "0x8d829e6629a7d3e11f00dac30bf686839de56db5"
  file: "contracts/BodyHub.sol"
  line: 90
  has: "require(hashTransaction(msg.sender, quantity) == hash, \"HASH_FAIL\");"
  says: "the signed hash names the sender of the mint: the buyer sends it"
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
- who: r-8d829e66, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BodyHub: three sale signers set at deployment (lines 24-26) with no setter; all three sales open.
    Moved from rotate-signer-before-migrating to fixed-signer (PQ-17), INFORMATIONAL. The old row wrongly took the
    owner for the signer. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all three mints require matchAddresSigner (BodyHub.sol:67,78,89,111) against signers set only at lines 24-26; no writer exists; slots 17-19 match, flags true, 223/333 minted"
  claims: "57bff821ab9edb3960eb8453cff7509efbd6519a3f77f1180a52659aff591b1e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the mint; the three signers are set at declaration only; they cannot make the key vouch"
  claims: "4b4350024fc5dfdddfa062002d454042924b56f31fec0c6a5a5b2b2732c6a198"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three sales, one fixed signer each, no writer after deployment; buyers send the signature and lose that sale, and no direct call replaces the signer"
  claims: "4a95dd889612c2e33dca1f2f10764cbc00b26cfc6610569923a7e49b3cdbcdb2"
related: []
---

## What happens

BodyHub's three NFT sales are all open, and each mint needs a signature from that sale's signer, recovered with ECDSA. The signers are set at deployment and nothing changes them. If one takes real code, buyers lose that sale and cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x8d829e6629a7d3e11f00dac30bf686839de56db5#code) compares the ECDSA-recovered address with one of three signers fixed at deployment.

## Reviewer notes

### Mechanism

SWhitelistMint, whitelistMint and publicSaleMint (BodyHub.sol lines 63-94) each require matchAddresSigner(hash, signature, signer) with _SWhitelistSigner, _WhitelistSigner or _PublicSigner; matchAddresSigner (line 111) compares the signer with OpenZeppelin ECDSA.recover, which calls ecrecover. The three signers are private variables initialised at lines 24-26 (storage slots 17-19 at the block hold 0x6a38...e650, 0xba19...472c, 0xf69e...900e) and no function in the contract writes them: the owner-only functions flip the sale flags, set prices, the limit and the base URI, mint (devMint) and withdraw. At block 26,438,999 all three sale flags are true and 223 of 333 tokens are minted, so the signed paths are open. The three signer accounts have no code and nonce 0. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: matchAddresSigner has none (line 111).
- Ruled out: a setter for the signers: none of the contract's functions writes _SWhitelistSigner, _WhitelistSigner or _PublicSigner (lines 24-26 are their only assignments).
- Ruled out: a closed path: all three sale flags are true and 110 tokens remain at the block.
- Ruled out: a direct path for buyers: no mint without a signature exists for users; the owner's devMint (lines 97-100) mints to any address, but that is the owner's act, not the signer's.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: justification corrected: each of the three sales has its own signer.
