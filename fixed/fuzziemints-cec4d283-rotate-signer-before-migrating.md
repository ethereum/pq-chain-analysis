---
id: fuzziemints-cec4d283-rotate-signer-before-migrating
format: 2
title: Fuzziemints purchases stop if the server's signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signing account takes real code, and the team can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  name: Fuzziemints
  project: sniftie
  code: verified
  code_url: https://etherscan.io/address/0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x762e5dc618914322f5ef50334d2334b2f4b71515'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Move the backend key to a fresh account and setBackend to it before putting real code on the old one.
evidence_level: source
checks:
- id: recover
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  line: 155
  has: require(messageHash.recover(signature) == _backend, "Content not signed by Sniftie");
  says: each purchase must carry a signature that recovers to the stored backend address
  for:
  - evidence-1
  - what
- id: recover-wl
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  line: 190
  has: require(messageHash.recover(signature) == _backend, "Content not signed by Sniftie");
  says: the whitelist purchase checks the signature against the same stored key
  for:
  - what
- id: rotate
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  lines:
  - 66
  - 68
  has: function setBackend(address backend) public
  says: setBackend installs a new key; the call needs the admin role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: backend
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: getBackend()(address)
  is: '0x7664872d96f846fb09691cb02a62d42be5a16943'
  says: the stored key at the block is 0x7664872d96f846fb09691cb02a62d42be5a16943
  for:
  - what
- id: backend-code
  code: '0x7664872d96f846fb09691cb02a62d42be5a16943'
  is: empty
  says: the stored key's account has no code, so its signatures still recover today
  for:
  - notes
- id: backend-nonce
  nonce: '0x7664872d96f846fb09691cb02a62d42be5a16943'
  is: 0
  says: the stored key's account has never sent a transaction; it is a signing-only key
  for:
  - notes
- id: backend-old
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: getBackend()(address)
  is: '0x650013e47449041f5c0d122298c4db195216082f'
  at: 13847986
  says: at an earlier block the stored key was a different address, so the key has been replaced before
  for:
  - action
- id: sale
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: getIsPublicSaleLocked()(bool)
  is: false
  says: the public sale is unlocked at the block
  for:
  - what
- id: supply
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: totalSupply()(uint256)
  is: 716
  says: 716 tokens of the collection exist at the block
  for:
  - what
- id: max
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  line: 25
  has: uint256 public constant FUZZIEMAX = 5555;
  says: the collection's mint cap is 5,555 tokens
  for:
  - what
- id: not-paused
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: paused()(bool)
  is: false
  says: token transfers and minting are not paused at the block
  for:
  - what
- id: ecdsa-empty
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: ECDSA.sol
  lines:
  - 170
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the library takes the precompile's answer and calls an empty answer an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: ECDSA.sol
  lines:
  - 20
  - 32
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes the purchase's recover revert
  for:
  - what
- id: admins
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 2
  says: two addresses hold the admin role that setBackend needs
  for:
  - action
  - justification
  - what
- id: admin-1
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x762e5dc618914322f5ef50334d2334b2f4b71515'
  says: the first admin member is 0x762e5dc618914322f5ef50334d2334b2f4b71515
  for:
  - notes
- id: admin-2
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  is: '0x07ebcc0400d154bd16a9cffde5aea0b0abfb5bd9'
  says: the second admin member is 0x07ebcc0400d154bd16a9cffde5aea0b0abfb5bd9
  for:
  - notes
- id: admin-1-live
  code: '0x762e5dc618914322f5ef50334d2334b2f4b71515'
  is: empty
  says: the first admin is an account with no code
  for:
  - notes
- id: admin-2-live
  code: '0x07ebcc0400d154bd16a9cffde5aea0b0abfb5bd9'
  is: empty
  says: the second admin is an account with no code
  for:
  - notes
- id: admin-1-nonce
  nonce: '0x762e5dc618914322f5ef50334d2334b2f4b71515'
  min: 1
  says: the first admin has sent transactions
  for:
  - notes
- id: admin-2-nonce
  nonce: '0x07ebcc0400d154bd16a9cffde5aea0b0abfb5bd9'
  min: 1
  says: the second admin has sent transactions
  for:
  - notes
- id: premint
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  lines:
  - 95
  - 98
  has: function premint() public
  says: premint, the one mint without a signature, is admin-only and subtracts the supply from a 205 cap
  for:
  - notes
- id: premint-max
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  line: 24
  has: uint256 public constant FUZZIE_PREMINT_MAX = 205;
  says: the premint allowance is 205 tokens
  for:
  - notes
- id: team
  source: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  file: Fuzziemints.sol
  line: 13
  has: // backend signer address used for checking if data was created by Sniftie's server
  says: the verified source names Sniftie's server as the holder of the signing key
  for:
  - project
  - what
- id: mint-tx
  tx: '0xdfa96035696d6dcaf89d788e15ac7872f51133f67db3e3152010bdd59b288bf3'
  to: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  ok: true
  says: a purchase call to this contract succeeded (block 13,191,681)
  for:
  - evidence-2
- id: mint-log
  logs: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000662bab52df3faf24c2a1c22a04cfbb75ea93c09'
  from: 13191681
  to: 13191681
  min: 1
  says: in that block the contract minted a token from zero to that purchase's buyer
  for:
  - evidence-2
- id: buyer-not-admin
  call: '0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0662bAb52Df3FAF24C2a1c22a04CfBb75ea93c09'
  is: false
  at: 13191681
  says: that buyer held no admin role at the mint's block, so the mint was not the admin-only premint
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cec4d283, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fuzziemints (verified source): both purchase functions require a signature whose plain-ecrecover
    recovery equals the stored _backend key (slot 13, matching getBackend()), with no ERC-1271 selector or code-size
    branch in the runtime code. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — the path is live at the
    block (public sale unlocked, unpaused, 716 of 5,555 minted), and every purchase reverts once the backend account
    (Sniftie''s server EOA, never-transacting) takes real code, until one of the two code-free DEFAULT_ADMIN_ROLE
    members (nonces 220 and 216) calls setBackend with a fresh key; an EIP-7702 delegation keeps working. Rotation
    is proven, not assumed: getBackend() returned 0x6500082f at block 13,847,986 and 0x76646943 by block 16,005,772.
    No unsigned mint remains (admin-only premint underflows its 205 cap at 716 minted), and the example purchase
    tx was a genuine signed purchase (buyer held no admin role at that block). Payouts sit in per-purchase charity
    clones; 0 ETH in the contract. Author and refuter agree (the refuter re-ran the payout and activity probes);
    no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both purchase functions recover to the stored backend key (lines 155, 190, the only signature checks), two live admins can setBackend first, sale open and unpaused at block; no duplicate filed."
  claims: "2f8abb3ff42a5aca7359365508c512379221cae8fdc904d928507936fd32d378"
related: []
---

## What happens

Fuzziemints mints NFTs when the buyer's message carries a signature that recovers to the address Sniftie's server signs with. Its public sale is open and unpaused, with 716 of 5,555 tokens. If that account takes real code, purchases revert until an admin replaces the key; a 7702 delegation works.

## Evidence

- [purchaseAndMint](https://etherscan.io/address/0xcec4d283aa944fbce8abf6aba8d0f7af37f570f4#code) requires each purchase's signature to recover to the stored backend address; setBackend replaces it.
- A [purchase](https://etherscan.io/tx/0xdfa96035696d6dcaf89d788e15ac7872f51133f67db3e3152010bdd59b288bf3) minted a token to its buyer through the signed path.

## Reviewer notes

### Mechanism

Sniftie's NFT contract keeps its trusted signing key in storage (line 14), written by the constructor (line 42) and by admin-only setBackend (lines 66-69). purchaseAndMint (line 155) and whitelistedPurchaseAndMint (line 190) require messageHash.recover(signature) == _backend; these are the only two signature checks in the verified source. The library is OpenZeppelin ECDSA: recover (lines 99-103) reverts on an invalid signature; an empty precompile answer is invalid (lines 170-173). Under EIP-8151 the precompile returns empty when the recovered account holds real code, so once Sniftie's server account takes real code every purchase call reverts; an EIP-7702 delegation still recovers and keeps purchases working. At block 26,438,999 the stored key is 0x7664872d96f846fb09691cb02a62d42be5a16943, an account with no code, never having sent a transaction (the source names Sniftie's server as its holder); the public sale is unlocked, 716 of the 5,555 tokens exist, the contract is not paused, and it holds no ETH. The admin role has two members, 0x762e...515 (nonce 220) and 0x07eb...5bd9 (nonce 216), both without code, so a fresh key can be installed anytime. The key was rotated once before: getBackend() returned 0x650013e47449041f5c0d122298c4db195216082f at block 13,847,986 and 0x7664...6943 by block 16,005,772, the study's last recorded recovery here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No other acceptance path for a signer with code: lines 155 and 190 are the only signature checks in the source; no ERC-1271, no code-size branch.
- Ruled out: The key is set and working: getBackend() is 0x7664...6943, its code is empty, and both mint functions compare the recovery against exactly this value.
- Ruled out: The path is not closed: the sale is unlocked, 716 of 5,555 tokens exist, minting is not paused, and an admin can re-lock the sale to reopen whitelist purchases (lines 62-65).
- Ruled out: No unsigned mint for anyone: premint is admin-only and subtracts the supply from a 205 cap, so at 716 minted the subtraction underflows and the call reverts by panic; buyers have no direct call that mints.
- Ruled out: Not a fixed-gas finding: the recovery is a plain call; the study's scan found no constant gas amount at the site.
- Ruled out: Nothing fails with nobody migrating: the family has no replays and the traced window holds no failed purchase; a real purchase only pays the recovery's higher price.
- Ruled out: Not a re-checked signature: the signature is checked inside the same call that mints, so no party holds a server signature and relies on a later on-chain check of it.
- Ruled out: The code here is the verified source read here: the scan matched this code hash directly; no proxy or delegation points elsewhere.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
