---
id: mdagbadge-a99586ca-rotate-signer-before-migrating
format: 2
title: Unused MDAG badge copy stops signed mints if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the active owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  name: MDAGBadge
  code: verified
  code_url: https://etherscan.io/address/0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1#code
  copies: 2
  family: 74761e7b1dece78ec7ad60a57bab8144
  upgradeable: 'no'
  admin: '0x1565345851075acd247bd58cfd462f8d8380a677'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setAuthorizationSigner before that key's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: return _recoverSigner(_toEthSignedMessageHash(digest), signature) == authorizationSigner;
  says: a signed mint counts only if the ECDSA recovery equals the stored authorizationSigner
  line: 134
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: return ecrecover(digest, v, r, s);
  says: the recovery is Solidity's ecrecover with no gas amount; a zero result is returned as is
  line: 171
  for:
  - what
- id: require
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: require(_verifyAuthorization(auth, signature), "Invalid authorization");
  says: mintWithDonation reverts unless the authorization verifies
  line: 65
  for:
  - evidence-1
  - what
- id: prices
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: require(auth.price == 0 || auth.price == VERIFIED_MINT_PRICE, "Invalid price");
  says: a signed mint is free or costs the verified price
  line: 63
  for:
  - what
- id: verprice
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: uint256 public constant VERIFIED_MINT_PRICE = 0.0005 ether;
  says: the verified price is 0.0005 ETH
  line: 11
  for:
  - what
- id: openprice
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: uint256 public constant OPEN_MINT_PRICE = 0.005 ether;
  says: the open price is 0.005 ETH
  line: 12
  for:
  - what
- id: mintopen
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: require(msg.value == OPEN_MINT_PRICE, "Invalid payment");
  says: mintOpen mints without a signature for the open price
  lines:
  - 77
  - 81
  for:
  - what
- id: setsigner
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: function setAuthorizationSigner(address signer) external onlyOwner {
  says: the owner replaces authorizationSigner with any non-zero address
  lines:
  - 83
  - 87
  for:
  - action
  - evidence-1
  - justification
- id: nonzero
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: require(initialAuthorizationSigner != address(0), "Invalid signer");
  says: the constructor refuses a zero signer, as the setter does at line 84
  line: 49
  for:
  - what
- id: counter
  source: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  file: contracts/MDAGBadge.sol
  has: totalMinted += 1;
  says: every mint, signed or open, raises totalMinted
  line: 122
  for:
  - what
- id: signer
  call: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  fn: authorizationSigner()(address)
  is: '0x50cf6359d66f22dbd208ac631e9365fbaedafb6e'
  says: the stored signer key
  for:
  - action
  - what
- id: signercode
  code: '0x50cf6359d66f22dbd208ac631e9365fbaedafb6e'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x50cf6359d66f22dbd208ac631e9365fbaedafb6e'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: owner
  call: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  fn: owner()(address)
  is: '0x1565345851075acd247bd58cfd462f8d8380a677'
  says: the owner who can call setAuthorizationSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1565345851075acd247bd58cfd462f8d8380a677'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x1565345851075acd247bd58cfd462f8d8380a677'
  is: 6
  says: the owner has sent 6 transactions by block 26,438,999
  for:
  - justification
- id: ownernonce-deploy
  nonce: '0x1565345851075acd247bd58cfd462f8d8380a677'
  is: 1
  at: 25098979
  says: the owner had sent 1 transaction at the deployment block, so 5 since
  for:
  - justification
- id: minted0
  call: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  fn: totalMinted()(uint256)
  is: 0
  says: no badge has been minted at this address
  for:
  - evidence-2
  - what
- id: before
  code: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  is: empty
  at: 25098978
  says: no code at block 25,098,978
  for:
  - what
- id: deployed
  code: '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  is: contract
  at: 25098979
  says: the contract exists from block 25,098,979
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: later-before
  code: '0xb06e93483363548a6ed33ef9bef0bbaa618d596a'
  is: empty
  at: 25098979
  says: the other MDAGBadge had no code yet when this one was deployed
  for:
  - what
- id: later-name
  call: '0xb06e93483363548a6ed33ef9bef0bbaa618d596a'
  fn: name()(string)
  is: MDAG Unity Badge
  says: the later deployment is an MDAG Unity Badge
  for:
  - evidence-2
  - what
- id: later-minted
  call: '0xb06e93483363548a6ed33ef9bef0bbaa618d596a'
  fn: totalMinted()(uint256)
  is: 211
  says: the later copy has minted 211 badges
  for:
  - evidence-2
  - what
- id: later-owner
  call: '0xb06e93483363548a6ed33ef9bef0bbaa618d596a'
  fn: owner()(address)
  is: '0x1565345851075acd247bd58cfd462f8d8380a677'
  says: the later copy has the same owner
  for:
  - evidence-2
  - what
- id: later-signer
  call: '0xb06e93483363548a6ed33ef9bef0bbaa618d596a'
  fn: authorizationSigner()(address)
  is: '0x50cf6359d66f22dbd208ac631e9365fbaedafb6e'
  says: the later copy trusts the same signer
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
- who: r-a99586ca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MDAGBadge 0xa99586ca (verified, not upgradeable). mintWithDonation mints a free or 0.0005 ETH
    badge only when the ECDSA recovery equals the stored authorizationSigner. That signer can never be zero, so
    a zero recovery reverts the mint. There is no ERC-1271 path. mintOpen mints without a signature for 0.005 ETH,
    which is a different act. setAuthorizationSigner (onlyOwner) replaces the key. Owner 0x1565...a677 has no code
    and sent 5 txs after deployment at block 25,098,979. At block 26,438,999: signer 0x50cf...fb6e has no code and
    nonce 0, totalMinted is 0, the contract holds no ETH and nothing pauses minting, so it is open but unused. The
    same owner''s later copy 0xb06e...596a uses the same signer and has minted 211; it is not reviewed in this card.
    Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating, impact liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads establish unused but available signed mints, signer-dependent recovery failure after migration, owner rotation, and no duplicate."
  claims: "35fa1e0830c289ffd3237856c6c5b8b918e9f05b77ae7bed4ea3c0b03da0f82a"
related: []
---

## What happens

This MDAG badge copy mints a free or 0.0005 ETH badge only with its stored signer's ECDSA signature. Nobody has minted here since deployment at block 25,098,979; the same owner's later copy minted 211. If the signer's account takes real code, signed mints revert; mintOpen still mints for 0.005 ETH.

## Evidence

- [mintWithDonation](https://etherscan.io/address/0xa99586caf41f6e2c4f9c29b28d4d710fad8838d1#code) needs ECDSA to recover authorizationSigner; setAuthorizationSigner, owner only, replaces it.
- totalMinted is 0 here; the owner's later [MDAG badge](https://etherscan.io/address/0xb06e93483363548a6ed33ef9bef0bbaa618d596a) has minted 211.

## Reviewer notes

### Mechanism

mintWithDonation (lines 57-75) requires the caller as minter, an unexpired deadline, a first mint for the caller, an unused donation hash and a price of 0 or 0.0005 ETH, then _verifyAuthorization (lines 128-135) builds an eth-signed digest of this address, chain id, minter, donation hash, price and deadline and requires the ecrecover result (line 171) to equal authorizationSigner. Under EIP-8151 a signer with real code makes ecrecover return zero; authorizationSigner can never be zero (lines 49 and 84), so the comparison fails and the mint reverts with "Invalid authorization". An EIP-7702 delegation at the signer still recovers. mintOpen (lines 77-81) mints without a signature for 0.005 ETH, ten times the verified price, and the free mints exist only on the signed path. setAuthorizationSigner (lines 83-87, onlyOwner) replaces the key. At block 26,438,999 authorizationSigner is 0x50cf...fb6e, an account with no code and nonce 0; the owner 0x1565...a677 is an account with no code that has sent 5 transactions since deployment; totalMinted is 0 and the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyAuthorization compares only the ecrecover result with authorizationSigner (line 134).
- Ruled out: the same act without a signature: mintOpen mints at 0.005 ETH, not free or at 0.0005 ETH, so it is a different act.
- Ruled out: an unset key or a key already with code: authorizationSigner is 0x50cf...fb6e, an account with no code.
- Ruled out: a closed path: nothing pauses minting, totalMinted is 0 of 30,000, and the owner is an account with no code that has sent transactions since deployment.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (line 171).
- Ruled out: the later MDAG badge 0xb06e...596a uses the same signer and owner; it is its own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
