---
id: rabbitars-65c234d0-rotate-signer-before-migrating
format: 2
title: 'Rabbitars: replace the whitelist signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the key can be replaced first, and minting is
  closed today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  name: Rabbitars
  code: verified
  code_url: https://etherscan.io/address/0xac805a864be8b5c6727a7ecd502c287a20c91379#code
  proxy_of: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  copies: 2
  family: f9256d6f2fb3c51a9d9fa1aa953c142d
  upgradeable: 'yes'
  admin: '0x5d6847e6e50a16f2cf0a821af1cbe4d00fbe5e12'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 236
impact: liveness
action: Replace the whitelist signer with setWhiteListSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 3169
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: each mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  lines:
  - 3179
  - 3185
  has: _getSigner( keccak256( abi.encodePacked(account, amount, reservationId) ), signature ) == signer;
  says: the recovered address must equal the signer passed in
  for:
  - evidence-1
  - what
- id: stored
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 3195
  has: _verifyWhiteListSignature(wallet, amount, reservationId, signature, whiteListSigner);
  says: the signer it compares with is the whitelist signer kept in storage
  for:
  - evidence-1
  - what
- id: setter
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  lines:
  - 3154
  - 3162
  has: function setWhiteListSigner(address newWhiteListSigner) public virtual onlyRole(CONTRACT_MANAGER_ROLE) {
    whiteListSigner = newWhiteListSigner;
  says: only an address with the contract-manager role can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  lines:
  - 3143
  - 3148
  has: function _authorizeUpgrade(address newImplementation) internal virtual override onlyRole(CONTRACT_MANAGER_ROLE)
    {}
  says: only a contract manager can replace the implementation
  for:
  - action
  - what
- id: upgrade-to
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: upgradeTo(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: missing role 0x8135f02737a6b32709c1f229001b55183df0d6abcb3022e8bae091ad43fd9e6d
  says: upgradeTo through the proxy needs the contract-manager role
  for:
  - action
  - what
- id: signer
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: getWhiteListSigner()(address)
  is: '0xfC1D2751816704A50b2c87ABAA459200c548bD44'
  says: the whitelist signer at the block
  for:
  - action
  - justification
- id: signer-code
  code: '0xfc1d2751816704a50b2c87abaa459200c548bd44'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xfc1d2751816704a50b2c87abaa459200c548bd44'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: owner()(address)
  is: '0x5d6847E6e50a16F2Cf0a821AF1CBe4d00fbe5E12'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x5d6847e6e50a16f2cf0a821af1cbe4d00fbe5e12'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x5d6847e6e50a16f2cf0a821af1cbe4d00fbe5e12'
  min: 1
  says: the owner's key has sent transactions, so it is live
  for:
  - notes
- id: manager0
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x8135f02737a6b32709c1f229001b55183df0d6abcb3022e8bae091ad43fd9e6d'
  - 0
  is: '0x5d6847E6e50a16F2Cf0a821AF1CBe4d00fbe5E12'
  says: the owner holds the contract-manager role
  for:
  - action
  - evidence-2
  - what
- id: manager1
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x8135f02737a6b32709c1f229001b55183df0d6abcb3022e8bae091ad43fd9e6d'
  - 1
  is: '0x98D25D94bA33286420E91Bf95e40d967AbC7A925'
  says: a second account holds the contract-manager role
  for:
  - evidence-2
  - what
- id: manager-count
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x8135f02737a6b32709c1f229001b55183df0d6abcb3022e8bae091ad43fd9e6d'
  is: 2
  says: two accounts hold the contract-manager role
  for:
  - evidence-2
- id: total-supply
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: TOTAL_SUPPLY()(uint256)
  is: 11953
  says: the supply cap fixed in the code
  for:
  - evidence-3
  - what
- id: cap
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 2987
  has: (ids.current() + amount) <= TOTAL_SUPPLY,
  says: mintTokens refuses once the counter reaches the supply cap
  for:
  - justification
  - what
- id: sequential
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  lines:
  - 2991
  - 2994
  has: for (uint256 i = 0; i < amount; i++) { _safeMint(account, ids.current()); ids.increment(); }
  says: tokens are minted with consecutive ids from one counter
  for:
  - evidence-3
  - what
- id: last-token
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: ownerOf(uint256)(address)
  args:
  - 11952
  is: '0x9D7a64811dB81f4B34741bBd51bfDd6663e0CE2b'
  says: token 11952 exists
  for:
  - evidence-3
  - what
- id: no-next-token
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: ownerOf(uint256)(address)
  args:
  - 11953
  reverts_with: 'ERC721: owner query for nonexistent token'
  says: no token 11953 exists, so the counter has reached the cap
  for:
  - evidence-3
  - what
- id: mint-a
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 3026
  has: mintTokens(msg.sender, amount);
  says: the first whitelist mint mints through mintTokens
  for:
  - what
- id: mint-b
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 3065
  has: mintTokens(msg.sender, amount);
  says: the second whitelist mint mints through mintTokens
  for:
  - what
- id: mint-c
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 3095
  has: mintTokens(msg.sender, amount);
  says: the public mint mints through mintTokens
  for:
  - what
- id: no-1271
  bytecode: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the code
  for:
  - what
- id: ecrecover
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 2750
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call that gets all gas
  for:
  - notes
- id: zero
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  lines:
  - 2750
  - 2753
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns no address is an error
  for:
  - what
- id: throws
  source: '0xac805a864be8b5c6727a7ecd502c287a20c91379'
  file: Rabbitars.sol
  line: 2604
  has: 'revert("ECDSA: invalid signature");'
  says: the error makes recover revert, so the mint call fails
  for:
  - what
- id: impl-slot
  storage: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ac805a864be8b5c6727a7ecd502c287a20c91379'
  says: the proxy runs the implementation at 0xac805a864be8b5c6727a7ecd502c287a20c91379
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65c234d041f9ef96e2f126263727dfa582206d82'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: own-token
  call: '0x65c234d041f9ef96e2f126263727dfa582206d82'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65c234d041f9ef96e2f126263727dfa582206d82'
  is: 1
  says: the contract holds one of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65c234d0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: Rabbitars (behind the proxy 0xac805a86) requires the stored whiteListSigner
    (proxy slot 0x228, key 0xfC1D...bD44, an account with no code and nonce 0, so presumed live) for a buyer''s
    mint, and only the CONTRACT_MANAGER_ROLE can replace it with setWhiteListSigner, held by the owner 0x5d68...5e12
    (nonce 106) and 0x98D2...A925. The sale is dormant rather than closed for good: the counter in slot 0x227 reads
    11,953 equal to the constant TOTAL_SUPPLY, token 11952 exists and 11953 does not, the owner''s own fiatPostMint
    of one token reverts ''Minting over max total supply'', and only an upgrade (also CONTRACT_MANAGER_ROLE-only)
    could reopen it, so the card states the dormancy rather than a live path. The contract holds one of its own
    tokens and no ETH, and the card says so. The refuter agreed with no objection and re-read the slot, both role
    members, the cap and the token boundaries itself.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A mint recovers the buyer's signature and accepts only the stored whitelist signer, which setWhiteListSigner replaces under the contract-manager role, and all 11,953 tokens exist so no buyer mint can run."
  claims: "d175cab4a197e39b42f718170b7b1ca3ae4952709bbd04fd97f621945040c99f"
related: []
---

## What happens

A buyer's mint needs the stored whitelist signer's signature; the code never asks that account. All 11,953 tokens are minted, so no buyer can mint with this code. A contract manager can replace the code; if minting returns, a signer with real code is refused. An EIP-7702 delegation still works.

## Evidence

- [The verified source](https://etherscan.io/address/0xac805a864be8b5c6727a7ecd502c287a20c91379#code) recovers each mint signature with ECDSA and accepts only the address it keeps as the whitelist signer.
- [setWhiteListSigner](https://etherscan.io/address/0xac805a864be8b5c6727a7ecd502c287a20c91379#code) replaces it; only the contract-manager role can call it, held by the owner [0x5d68…5e12](https://etherscan.io/address/0x5d68e6e50a16f2cf0a821af1cbe4d00fbe5e12) and one other account.
- The [token numbered 11952](https://etherscan.io/token/0x65c234d041f9ef96e2f126263727dfa582206d82?a=11952) has an owner and 11953 does not exist, so no buyer mint can succeed.

## Reviewer notes

### Mechanism

Three buyer mints (whitelistPartOneMintTokens, whitelistPartTwoMintTokens, publicMintTokens) require _canMint (lines 3004, 3039, 3077). _canMint passes the stored whiteListSigner to _verifyWhiteListSignature (line 3195), which hashes account, amount and reservation id with keccak256, wraps that with toEthSignedMessageHash and recovers with OpenZeppelin's ECDSA recover (line 3169); the recovered address must equal the stored one (line 3185). recover reverts when ecrecover returns the zero address (lines 2750-2753 and 2603-2604), which is what the change makes it do for an account with real code; a 7702 delegation still recovers. setWhiteListSigner (lines 3154-3162) writes the key and needs CONTRACT_MANAGER_ROLE, held by the owner and one more account. Every buyer mint ends in mintTokens (lines 2985-2995), which mints consecutive ids and requires ids.current() + amount <= TOTAL_SUPPLY; the last token is 11,952 and 11,953 is the cap, so every buyer mint reverts there today, and only a new implementation can change that (_authorizeUpgrade, lines 3143-3148). The proxy's implementation slot holds 0xac805a864be8b5c6727a7ecd502c287a20c91379, whose code hash is the dossier's, and owner() is 0x5d6847e6e50a16f2cf0a821af1cbe4d00fbe5e12, an account without code with nonce 106.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and the only recovery in the source is ECDSA recover.
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover directly (line 2750) and forwards all gas, so nothing here fails on the change's price alone.
- Ruled out: a second signed path: the only signature check is _verifyWhiteListSignature, reached from the three buyer mints; the contract has no permit or meta-transaction.
- Ruled out: a buyer mint without a signature: mintReserveTokens and fiatPostMint are admin-only and both end in the same capped mintTokens, so they mint nothing either.
- Ruled out: an unused implementation: this address is a proxy in use, with 236 transactions calling it in the 90 days to the block, and its implementation slot points at 0xac805a864be8b5c6727a7ecd502c287a20c91379.
- Ruled out: the contract holding nothing: it holds no ETH and one of its own tokens, so the card does not say it holds nothing.
- Ruled out: another address running this code: the study counts two; every read here is this address's own.
- Ruled out: the signer being dead or already a contract: it is an account without code that has never sent a transaction, so the key is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
