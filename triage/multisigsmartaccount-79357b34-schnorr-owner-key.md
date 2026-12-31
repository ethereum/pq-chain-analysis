---
id: multisigsmartaccount-79357b34-schnorr-owner-key
format: 2
title: A quantum computer could forge this account's Schnorr owner signature
status: candidate
severity: MEDIUM
justification: The owner key is a Schnorr key checked with secp256k1 arithmetic; only an upgrade its signers sign can replace it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x79357b346593dfa7d135d4651578b08039193743"
  name: "MultiSigSmartAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79357b346593dfa7d135d4651578b08039193743#code
  proxy_of: "0x379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  copies: 5
  family: "0x5c60a100c94f91402f4ad4488319c1cd7337e07c7eea2115720f3ebbe3f155ec"
  upgradeable: "yes"
  admin:
value:
  usd: 3028735
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the account, with a user operation its signers sign, to a post-quantum signature check, or move the funds.
evidence_level: source
checks:
- id: impl
  storage: "0x79357b346593dfa7d135d4651578b08039193743"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  says: the proxy runs the verified MultiSigSmartAccount implementation
  for: [what]
- id: schnorr-ecrecover
  source: "0x379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  file: contracts/schnorr/Schnorr.sol
  line: 22
  has: "address R = ecrecover(sp, parity, px, ep);"
  says: a Schnorr signature is checked with secp256k1 arithmetic through ecrecover
  for: [what, evidence-1]
- id: schnorr-key
  source: "0x379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  file: contracts/schnorr/Schnorr.sol
  line: 25
  has: "e == keccak256(abi.encodePacked(R, uint8(parity), px, hash)) ? address(uint160(uint256(px))) : address(0);"
  says: the signer it returns is the public key's x-coordinate, read as an address
  for: [what, evidence-1]
- id: userop
  source: "0x379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  file: contracts/MultiSigSmartAccount.sol
  lines: [156, 157]
  has: "if (!hasRole(OWNER_ROLE, recovered)) return SIG_VALIDATION_FAILED;"
  says: a user operation passes only if that key holds the owner role
  for: [what, evidence-1, justification]
- id: upgrade-self
  source: "0x379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  file: contracts/MultiSigSmartAccount.sol
  lines: [192, 193]
  has: "_requireSelfCall();"
  says: an upgrade must come from the account itself, that is from a signed user operation
  for: [justification, action]
- id: owner-role
  call: "0x79357b346593dfa7d135d4651578b08039193743"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e", "0xe8d708dcd0a0aff3322d36e868a73da926027e1a"]
  is: "true"
  says: the owner role belongs to the key 0xe8d7...7e1a
  for: [what, evidence-2]
- id: one-key
  logs: "0x79357b346593dfa7d135d4651578b08039193743"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 26451055
  count: 2
  says: two roles were ever granted here, the admin and owner roles of that one key
  for: [evidence-2]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x79357b346593dfa7d135d4651578b08039193743"]
  is: "727252829747"
  says: the account holds 727,252.83 USDC
  for: [evidence-2]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x79357b346593dfa7d135d4651578b08039193743"]
  is: "1629786128816370822728"
  says: and 1,629.79 ETH
  for: [evidence-2]
- id: combined-key
  source: "0x379d71f6e7d0df0095bd76ef662724cb0138f6ee"
  file: contracts/MultiSigSmartAccount.sol
  line: 56
  has: "// grant owner role for every schnorr's combinedPubKey"
  says: each owner is a combined Schnorr public key
  for: [what, notes]
- id: userops
  call: "0x79357b346593dfa7d135d4651578b08039193743"
  fn: getNonce()(uint256)
  is: "7"
  says: the account's EntryPoint nonce is 7, so its owner key has signed user operations
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature and isValidSignature accept only _verifySchnorr (secp256k1 via ecrecover, Schnorr.sol:22-25) for the one OWNER_ROLE key granted since creation; upgrade needs self-call"
  claims: "2d54fc8bb2085707e16151d4849469c1f89b07df3a8c6bc7e35472beb034ae09"
related: []
---

## What happens

This smart account runs user operations signed by its owners' combined Schnorr key, checked with secp256k1
arithmetic through ecrecover. A quantum computer could compute that key's secret from its public key and sign any
operation, including one that empties the account.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x379d71f6e7d0df0095bd76ef662724cb0138f6ee#code) accepts a Schnorr signature whose key holds the owner role;
  the key is checked with secp256k1 arithmetic.
- [The account](https://etherscan.io/address/0x79357b346593dfa7d135d4651578b08039193743) holds 727,252.83 USDC and 1,629.79 ETH under one owner key.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of MultiSigSmartAccount `0x379d71f6` (ERC-4337, EntryPoint v0.6). _validateSignature
(lines 145-159) calls _verifySchnorr (Schnorr.sol, lines 7-26): it calls ecrecover with the key's x-coordinate as `r`
to compute the signature's nonce point, checks the challenge, and returns the x-coordinate cast to an address, which
must hold OWNER_ROLE. initialize granted that role to one combined key; upgrades need a self-call, so only a user
operation the key signs can change the check. A quantum computer recovers the secret from the public key and signs.

### Checks

- Header facts at block 26,590,000; 5 proxies created in blocks 26,438,000 to 26,588,999 run this implementation (the
  post-snapshot proxy rows of #524). They hold $5.96M in total; this one holds the most.
- Not affected by EIP-8151 (the post-snapshot scan's question): the address ecrecover returns here is the signature's
  nonce point, so only whoever knows that nonce could give it code, which voids that one signature and no other.
- The owner key's address is not an account anyone controls (an x-coordinate, not a hashed public key), so no direct
  call can stand in for a signature.
- The account's EntryPoint nonce is 7: its key has signed user operations.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once,
  not re-run here. All of it, $3.2M, came from 0xfee6f6b2af0d10a49f5c0be08e0a294a9988fba7, an account without code. The
  owner's combined key has no account of its own that could pay in, and nothing ties that payer to the key.

### Questions

- Whose money does this account hold, the owners' own or their customers'?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #561, family 0x5c60a100 of the post-snapshot proxy rows).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): none were open; the combined key and the account's use (nonce 7) checked; MEDIUM unchanged.
- 2026-12-31: back to a candidate: a confirmed card that holds money needs `whose`, and nothing shows it (#6921).
