---
id: cybergorillas-1e1b4e12-permit-signature
format: 2
title: A quantum computer can forge CyberGorillas permits and take holders' tokens
status: candidate
severity: HIGH
justification: A forged holder signature moves the token; the contract cannot change and a migrated account keeps its key.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  name: "CyberGorillas"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x920c45c8b55ef02ecccd7e321e45077d858aec31"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a replacement collection with no ECDSA-only permit and let holders move their tokens to it.
evidence_level: source
sources:
- who: "skylenet:T-01a265ec-d446-77f7-b7e3-98c34460a671"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/permitAll accept only ecrecover signers (ERC721.sol 203-207, 236-239), no ERC-1271 or upgrade selector, and permit-live/permitall-live/permit-nonowner show the path is live at the block."
  claims: "6e5e8876dfffa1d67c5d908fe2770a521c3b8797fb2cfd718dc64ccd23d9ab73"
related: [cybergorillas-1e1b4e12-signed-shortcut-lost]
checks:
- id: permit-deadline
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 188
  has: require(block.timestamp <= deadline, "PERMIT_DEADLINE_EXPIRED");
  says: the deadline the signer picks is the only time guard on permit
  for: [notes]
- id: permit-nonce
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 199
  has: nonces[tokenId]++
  says: permit takes a per-token nonce from storage
  for: [notes]
- id: permit-recover
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 203
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for: [what, evidence-1]
- id: permit-nonzero
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 205
  has: require(recoveredAddress != address(0), "INVALID_PERMIT_SIGNATURE");
  says: permit refuses a zero recovered address
  for: [notes]
- id: permit-owner
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 207
  has: 'require(recoveredAddress == owner || isApprovedForAll[owner][recoveredAddress], "INVALID_SIGNER");'
  says: permit accepts the token's owner or an operator approved for all as signer
  for: [what, justification]
- id: permit-approve
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 210
  has: getApproved[tokenId] = spender;
  says: a valid permit approves the spender for that token
  for: [what]
- id: permitall-recover
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 236
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permitAll recovers the signer with ecrecover
  for: [what]
- id: permitall-owner
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 239
  has: '(recoveredAddress != address(0) && recoveredAddress == owner) || isApprovedForAll[owner][recoveredAddress],'
  says: permitAll accepts the named owner, or an operator of that owner, as signer
  for: [what]
- id: permitall-approve
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 244
  has: isApprovedForAll[owner][operator] = true;
  says: a valid permitAll approves an operator for all the owner's tokens
  for: [what]
- id: domain-chain
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 250
  has: block.chainid == INITIAL_CHAIN_ID
  says: the domain separator binds the chain id
  for: [notes]
- id: no-1271
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "1626ba7e"
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for: [what, justification]
- id: no-1271-legacy
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "20c13b0b"
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for: [what]
- id: no-upgrade
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "3659cfe6"
  absent: true
  says: the code has no upgradeTo selector
  for: [justification, notes]
- id: no-upgrade-call
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "4f1ef286"
  absent: true
  says: the code has no upgradeToAndCall selector
  for: [justification, notes]
- id: no-pause
  selector: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: paused()
  absent: true
  says: the deployed code has no paused() function
  for: [notes]
- id: contract
  code: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  is: contract
  bytes: 11418
  says: the address runs an 11,418-byte contract with no proxy
  for: [justification, notes]
- id: owner
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: owner()(address)
  is: "0x920c45c8b55ef02ecccd7e321e45077d858aec31"
  says: the contract's owner is this address
  for: [action, notes]
- id: owner-eoa
  code: "0x920c45c8b55ef02ecccd7e321e45077d858aec31"
  is: empty
  says: the owner is an account with no code
  for: [action, notes]
- id: owner-slot
  storage: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  slot: "0xabd6e7cb50984ff9c2f3e18a2660c3353dadf4e3291deeb275dae2cd1e44fe05"
  is: "0x00000000000000000000000018e9c370e0eed38964e9fea88533154a89fd7ecb"
  says: the storage slot permit reads for token 1 holds that token's owner
  for: [evidence-2]
- id: permit-nonowner
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: permit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args: ["0x000000000000000000000000000000000000bEEF", 1, 4000000000, 27, "0x824e992261a6b3fd549ccb742b09a5eb80dbecabbd87c372429c55e7d0adb313", "0x6495d1f2bb2c32da9d5e56b59ecb1cb8859f6ed5148fd72e734aef856db1adbe"]
  reverts_with: INVALID_SIGNER
  says: a permit signed by a key that is not token 1's owner reverts
  for: [evidence-3, what]
- id: permit-live
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: permit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args: ["0x000000000000000000000000000000000000bEEF", 1, 4000000000, 27, "0x824e992261a6b3fd549ccb742b09a5eb80dbecabbd87c372429c55e7d0adb313", "0x6495d1f2bb2c32da9d5e56b59ecb1cb8859f6ed5148fd72e734aef856db1adbe"]
  override:
    "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821":
      stateDiff:
        "0xabd6e7cb50984ff9c2f3e18a2660c3353dadf4e3291deeb275dae2cd1e44fe05": "0x00000000000000000000000021b321660d782673492dada0d0414cae08218948"
  is: 0x
  says: the same permit succeeds once token 1's owner is the address of its signing key
  for: [evidence-3, what]
- id: permitall-live
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: permitAll(address,address,uint256,uint8,bytes32,bytes32)()
  args: ["0x21b321660d782673492dada0d0414cae08218948", "0x000000000000000000000000000000000000bEEF", 4000000000, 28, "0x7bae454b99975280570545d8b8a1005dd2de8b73f42bb54691305967da7cae07", "0x5913bdf076530669b1fef25cb38402ea9b09ac9f1b51bd6b793649a8d2f01004"]
  is: 0x
  says: permitAll accepts a fresh ECDSA signature by the key of the owner it names
  for: [evidence-3, what]
- id: supply
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: totalSupply()(uint256)
  is: 2411
  says: 2,411 tokens exist
  for: [evidence-2, notes]
- id: holder
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: ownerOf(uint256)(address)
  args: [1]
  is: "0x18e9c370e0eed38964e9fea88533154a89fd7ecb"
  says: an account other than the contract holds token 1
  for: [evidence-2, notes]
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ["0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"]
  is: 0
  says: the contract holds no ETH
  for: [notes]
---

## What happens

CyberGorillas holders approve a spender by signing a permit or permitAll with ECDSA; the contract accepts only the holder's key and has no ERC-1271 path. A quantum computer that derives a holder's key forges it and moves the token. The contract cannot change.

## Evidence

- [permit](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) recovers the signer with ecrecover and approves if it is the owner or an operator; no ERC-1271 path.
- [2,411 tokens](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#readContract) exist, and token 1 is held by an account that is not the contract.
- [The signed path](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#readContract) is live: permitAll signed by its owner's key returns, and a permit by another key reverts.

## Reviewer notes

### Mechanism

permit (ERC721.sol 180-213) takes a deadline (188), builds an EIP-712 digest from DOMAIN_SEPARATOR (bound to the chain id, 250), the spender, the token id, nonces[tokenId]++ (199) and the deadline, recovers the signer with ecrecover (203), requires it to be non-zero (205) and the token's owner or an operator approved for all (207), then sets getApproved (210). permitAll (215-247) does the same for an owner argument (236-241) with a per-owner nonce and sets isApprovedForAll (244). Neither asks the signer's code; both ERC-1271 selectors are absent. The code has no upgrade selector, no proxy, no paused() function; owner() is an account with no code. A forged holder key signs a permit for a spender it controls; transferFrom (119-147) then moves the token. A holder whose account takes an EIP-7702 delegation keeps the same key and address, so the signature still recovers to the owner.

### Checks

- permit-live and permitall-live show a valid ECDSA signature by the owner's key passes; permit-nonowner shows another key reverts INVALID_SIGNER. The permit-live stub sets token 1's owner slot (owner-slot) to the signer's address.
- No ERC-1271 selector, upgrade selector or paused() in the runtime code; owner-eoa: the owner has no code. The checks show no function that changes code.
- totalSupply is 2,411 and token 1 has a holder; the contract holds no ETH and no priced token, so value.usd stays 0 and the exposure is the holders' tokens (not pooled).
- Rating (quantum-exposure rubric): (1) impact: a key holder's tokens can be taken; not pooled, so not CRITICAL. (2) fix: the contract cannot change; a holder who migrates the account to 7702 keeps the key, so stays forgeable; only moving the token to a new address, or a replacement collection, removes it. (3) HIGH row: users' own funds forgeable after account migration, contract cannot change. (4) not in doubt. (5) no team statement.
- Only a holder whose key is public (it has signed a transaction) is exposed; not read here.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26,438,999; rated HIGH as a PQ-1 discovery from lane reader-71's reading of #1539.
- 2026-12-12: #2082: re-read at block 26,438,999; added checks for the zero-address guard, deadline, per-token nonce, chain-bound domain, owner with no code, no paused(), and the live permit/permitAll pass-and-revert pair; corrected the action (ERC-1271 would not stop a forged EOA key) and the title and evidence wording; HIGH kept, status candidate.
- 2026-12-12: #2082: rating HIGH kept (lead's ruling): every immutable ECDSA-only permit on a holder's own assets is HIGH by the row "users' own funds that stay forgeable after they migrate their account, in a contract that cannot change" (as dai-6b175474, wsteth-7f39c581, ghotoken-40d16fc0, usde-4c9edd58, ostoken-f1c9acdc, metamorpho-beef0173); moving the token to a fresh address is not migrating the account, so it is not MEDIUM.
