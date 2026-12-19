---
id: mint-2817ece7-fixed-signer
format: 2
title: Mint stops accepting signatures if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Accepts the signer's signatures until its account takes real code; then mint reverts and no function
  replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  name: Mint
  code: verified
  code_url: https://etherscan.io/address/0x2817ece71692b86037e071990fcaa1fa03331a3f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the backend signer's account an EOA or an EIP-7702 delegation, or deploy a new contract with a new
  signer first.
evidence_level: source
checks:
- id: signer-set
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: contracts/Mint.sol
  line: 21
  has: signer = 0x387f63597FD3afC63C2F7117A1ae5ee4cFd001c9;
  says: the constructor sets the signer to a fixed address
  for:
  - action
  - evidence-1
  - what
- id: signer-value
  call: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: signer()(address)
  is: '0x387f63597FD3afC63C2F7117A1ae5ee4cFd001c9'
  says: signer() returns the fixed signer at the block
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  slot: 2
  is: '0x000000000000000000000000387f63597fd3afc63c2f7117a1ae5ee4cfd001c9'
  says: the signer is stored in slot 2 at the block
  for:
  - notes
- id: signer-eoa
  code: '0x387f63597fd3afc63c2f7117a1ae5ee4cfd001c9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x387f63597fd3afc63c2f7117a1ae5ee4cfd001c9'
  is: 258
  says: the signer account has sent 258 transactions at the block
  for:
  - evidence-2
- id: eip712
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: contracts/Mint.sol
  line: 34
  has: _hashTypedDataV4(
  says: the mint digest is an EIP-712 typed-data hash
  for:
  - what
- id: recover
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: contracts/Mint.sol
  line: 56
  has: address recovered = digest.recover(signature);
  says: mint recovers the signer from the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: contracts/Mint.sol
  line: 58
  has: require(recovered == signer, "Bad signature");
  says: mint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: used-nonce
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: contracts/Mint.sol
  line: 60
  has: usedNonces[nonce] = true;
  says: mint marks the nonce used
  for:
  - what
- id: no-mint
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: contracts/Mint.sol
  lines:
  - 60
  - 63
  has: '// TODO: Add your mint logic here'
  says: mint only marks the nonce used and has no token logic
  for:
  - what
- id: precompile
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: ECDSA.sol
  line: 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty precompile result is treated as an invalid signature
  for:
  - what
- id: revert
  source: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  file: ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts when ecrecover returns no address
  for:
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned EIP text: ecrecover returns nothing for an account with real code, except a 7702 delegation'
  for:
  - what
- id: gasfwd
  bytecode: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  has: 855afa1580156108c8
  says: the runtime forwards all remaining gas to its only static call
  for:
  - notes
- id: no-1271
  bytecode: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  has: 1626ba7e
  absent: true
  says: the runtime has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  has: 20c13b0b
  absent: true
  says: the runtime has no legacy isValidSignature selector
  for:
  - notes
- id: sel-mint
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: mint(uint256,uint256,bytes)
  says: the runtime exposes mint
  for:
  - evidence-3
  - what
- id: sel-signer
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: signer()
  says: the runtime exposes signer()
  for:
  - evidence-3
  - what
- id: sel-nonces
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: usedNonces(uint256)
  says: the runtime exposes usedNonces(uint256)
  for:
  - evidence-3
  - what
- id: sel-domain
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: eip712Domain()
  says: the runtime exposes eip712Domain()
  for:
  - evidence-3
  - what
- id: sel-typehash
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: MINT_TYPEHASH()
  says: the runtime exposes MINT_TYPEHASH()
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: owner()
  absent: true
  says: the runtime has no owner() function
  for:
  - evidence-3
  - what
- id: no-setsigner
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-upgrade
  selector: '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2817ece71692b86037e071990fcaa1fa03331a3f'
  is: 0
  says: the contract holds no ETH at the block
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
- who: r-2817ece7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The row moves from rotate-signer-before-migrating to fixed-signer (PQ-17) because the signer is
    fixed in the constructor and no function or upgrade can replace it; the study filed the row LOW and a migration
    notice is INFORMATIONAL. The refuter agreed on every part, confirming the signer is an account with no code,
    the runtime exposes no setter, initializer or upgrade, and the recovery forwards all gas so there is no fixed-gas
    issue. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mint recovers with ECDSA and compares with the constructor's signer, and no function or upgrade can replace that key."
  claims: "40893d0d77bc00f716cb522f5e0a89dd3dc9e5531cf3a07679d553bb68eebdd4"
related: []
---

## What happens

The Mint contract checks an EIP-712 signature from one fixed signer and marks the nonce used; it has no token logic. If the signer's account takes real code, recovery returns nothing, so mint reverts for valid signatures; an EIP-7702 delegation still works. No function can replace the signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x2817ece71692b86037e071990fcaa1fa03331a3f#code) sets the signer in the constructor and compares each recovery with it in mint.
- The [signer account](https://etherscan.io/address/0x387f63597FD3afC63C2F7117A1ae5ee4cFd001c9) has no code at the block, so it signs as an EOA today.
- The [verified source](https://etherscan.io/address/0x2817ece71692b86037e071990fcaa1fa03331a3f#code) has no setter, owner or upgrade function; the runtime exposes only five functions.

## Reviewer notes

### Mechanism

The Mint contract inherits OpenZeppelin EIP712 (domain MintAuth, version 1). Its constructor sets signer = 0x387f63597FD3afC63C2F7117A1ae5ee4cFd001c9 (Mint.sol line 21); storage slot 2 holds that address at the block. mint(nonce, expiry, signature) checks block.timestamp <= expiry and !usedNonces[nonce], builds the EIP-712 digest of Mint(msg.sender, nonce, expiry) with _hashTypedDataV4 (line 34), calls ECDSA.recover(digest, signature) (line 56), requires the result to equal signer (line 58) and sets usedNonces[nonce] = true (line 60); it has no token logic. OpenZeppelin ECDSA 5.0.1 calls the ecrecover precompile (ECDSA.sol line 142); when it returns address(0), tryRecover returns InvalidSignature (line 144) and recover reverts with ECDSAInvalidSignature (line 167). Under EIP-8151 an account with real code (not an EIP-7702 delegation) makes ecrecover return empty output, so recover reverts and mint fails for every valid signature. No function writes signer: the runtime exposes only mint, signer, usedNonces, eip712Domain and MINT_TYPEHASH (no owner, setSigner or upgradeTo), and its single STATICCALL is preceded by GAS, forwarding all remaining gas. The signer has no code at the block and nonce 258.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: mint compares the ECDSA-recovered address with the stored signer; the runtime has no isValidSignature selector (0x1626ba7e or 0x20c13b0b).
- Ruled out: A setter or upgrade path: the runtime exposes only mint, signer, usedNonces, eip712Domain and MINT_TYPEHASH; owner(), setSigner(address) and upgradeTo(address) are absent, the verified source has no other function, and there is no delegatecall.
- Ruled out: The signer is set and is not a contract: signer() returns 0x387f63597fd3afc63c2f7117a1ae5ee4cfd001c9 (slot 2), the account has empty code at the block and nonce 258.
- Ruled out: A direct call or second path: mint is the only state-changing function and it always recovers a signature; no other function marks a nonce or writes the signer.
- Ruled out: The study's 90-day activity count is 0, the contract holds 0 ETH and 0 priced tokens, and no copies or dependents are listed; a contract with no calls in the 90 days before the block is still filed.
- Ruled out: No replay or real transaction is in the dossier (scan and use are empty), so the card rests on source and state; the effect follows from ecrecover returning empty for an account with real code.
- Ruled out: An EIP-7702 delegation at the signer keeps working; the loss needs the signer's account to take real code.
- Ruled out: The runtime's single STATICCALL is preceded by GAS, so no fixed gas amount is given to the precompile; nothing fails on activation day and the fault starts only if the signer's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
