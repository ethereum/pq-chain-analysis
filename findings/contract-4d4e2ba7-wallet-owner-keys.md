---
id: contract-4d4e2ba7-wallet-owner-keys
format: 2
title: Tokenbound account moves its assets on its NFT holder's ECDSA signature
status: confirmed
severity: MEDIUM
justification: A forged holder key moves what this account holds; MEDIUM as the holder can move the NFT to a new account.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4d4e2ba77409a046c8ec8fd8b1a59addd3e12bd6"
  name: "AccountV3Upgradable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d4e2ba77409a046c8ec8fd8b1a59addd3e12bd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xd497caa0cf49fafde636eaac80c1b7c4a9f4de97"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the NFT that owns this account to a post-quantum smart account, and remove any ECDSA keys given permission.
evidence_level: source
checks:
- id: clone
  bytecode: '0x4d4e2ba77409a046c8ec8fd8b1a59addd3e12bd6'
  has: 363d3d373d3d3d363d7341c8f39463a868d3a88af00cd0fe7102f30e44ec5af4
  says: the account is a minimal clone of the AccountV3 logic
  for:
  - what
  - notes
- id: token
  call: '0x4d4e2ba77409a046c8ec8fd8b1a59addd3e12bd6'
  fn: token()(uint256,address,uint256)
  is:
  - 1
  - '0x6243dcb83355b2f591e0cda73b6a6ec3f43a8a78'
  - 1
  says: the account belongs to token 1 of this NFT contract on mainnet
  for:
  - what
  - evidence-3
- id: holder
  call: '0x6243dcb83355b2f591e0cda73b6a6ec3f43a8a78'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xd497caa0cf49fafde636eaac80c1b7c4a9f4de97'
  says: the NFT's holder
  for:
  - evidence-3
  - whose
- id: holder-code
  code: '0xd497caa0cf49fafde636eaac80c1b7c4a9f4de97'
  is: empty
  says: 'the holder has no code: it signs with ECDSA'
  for:
  - evidence-3
  - justification
- id: ecdsa
  source: '0x41c8f39463a868d3a88af00cd0fe7102f30e44ec'
  file: src/AccountV3.sol
  line: 211
  has: (signer, _error) = ECDSA.tryRecover(hash, signature);
  says: a signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: v-zero
  source: '0x41c8f39463a868d3a88af00cd0fe7102f30e44ec'
  file: src/AccountV3.sol
  line: 195
  has: if (v == 0) {
  says: only a v byte of 0 selects a contract signature
  for:
  - what
  - evidence-1
- id: signer-check
  source: '0x41c8f39463a868d3a88af00cd0fe7102f30e44ec'
  file: src/AccountV3.sol
  line: 215
  has: return _isValidSigner(signer, "");
  says: the recovered address must be a valid signer
  for:
  - evidence-2
- id: owner-signs
  source: '0x41c8f39463a868d3a88af00cd0fe7102f30e44ec'
  file: src/AccountV3.sol
  lines:
  - 170
  - 177
  has: if (signer == _owner) return true;
  says: the NFT's owner, its root owner, or a permitted address signs
  for:
  - evidence-2
  - action
- id: userop
  source: '0x41c8f39463a868d3a88af00cd0fe7102f30e44ec'
  file: src/abstract/ERC4337Account.sol
  line: 43
  has: if (_isValidSignature(_getUserOpSignatureHash(userOp, userOpHash), userOp.signature)) {
  says: ERC-4337 operations are validated with that signature
  for:
  - what
  - justification
- id: entrypoint-exec
  source: '0x41c8f39463a868d3a88af00cd0fe7102f30e44ec'
  file: src/AccountV3.sol
  line: 227
  has: if (executor == address(entryPoint())) return true;
  says: the entry point may execute any call for the account
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone names token 1 of 0x6243dcb8, its holder has no code, and AccountV3.sol:211 recovers with ECDSA unless v is 0; the entry point then executes the validated call."
  claims: "98cbee50d93e7bb433633f068129be2cf514b4f7cb1b6ba6e35705518ba50d41"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the ERC-6551 clone's ECDSA-only holder signature, its code-less holder and the entrypoint executor path are read in verified source at the block"
  claims: "50ef80c4f8e81b8ee96568faaf07a3e652dfad2acca2b606f76afa553a4b9c0b"
related: []
---

## What happens

This ERC-6551 account belongs to whoever holds one NFT. It accepts that holder's ECDSA signature for ERC-4337 operations and ERC-1271 checks; the signature's last byte picks ECDSA. The holder has no code, so a quantum attacker who recovers the holder's key can move what the account holds.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x41c8f39463a868d3a88af00cd0fe7102f30e44ec#code) recovers the signer with ECDSA unless the signature's v byte is 0, which selects a contract signature.
- [_isValidSigner](https://etherscan.io/address/0x41c8f39463a868d3a88af00cd0fe7102f30e44ec#code) accepts the NFT's owner, its root owner, or an address the root owner gave permission.
- [token](https://etherscan.io/address/0x4d4e2ba77409a046c8ec8fd8b1a59addd3e12bd6#code) names token 1 of [this NFT](https://etherscan.io/address/0x6243dcb83355b2f591e0cda73b6a6ec3f43a8a78#code), whose holder has no code.

## Reviewer notes

### Mechanism

validateUserOp (ERC4337Account.sol, line 43) and isValidSignature both call _isValidSignature (AccountV3.sol, lines 185 to 216). A v byte of 0 takes the contract-signature branch, which asks ERC-1271; any other v is recovered with ECDSA.tryRecover (line 211), and the address must pass _isValidSigner (lines 159 to 178): the NFT's owner, the root owner of a tree of accounts, or an address with permission. The entry point is a valid executor (line 227), so a validated operation runs any call. The holder can also call the account directly. The clone's footer fixes chain 1, the NFT contract and token 1. Because the signer picks the scheme, a holder whose address takes post-quantum keys stays forgeable through v other than 0; a holder that is a contract has no key that ECDSA can recover.

### Checks

- eth_getCode at block 26,590,000: 173 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- a 173-byte minimal clone: it delegatecalls the AccountV3 logic fixed in its first 45 bytes, so neither the account nor its logic has an upgrade function
- owner() at block 26,590,000: 0xd497caa0cf49fafde636eaac80c1b7c4a9f4de97
- Sourcify/Blockscout for 0x4d4e2ba77409a046c8ec8fd8b1a59addd3e12bd6: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The account holds nothing at this block and has sent no transaction.
- Ruled out under EIP-8151: a holder with code still signs through the v = 0 branch.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
