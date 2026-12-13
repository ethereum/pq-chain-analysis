---
id: imdcets-b873f7b1-rotate-signer-before-migrating
format: 2
title: IMD Cets's voucher signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves to real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  name: ImdCets
  code: verified
  code_url: https://etherscan.io/address/0xb873f7b15ca5008a8694df01a6b35bd3147c01c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ca0eb3171a881b21735dd1777659a86ae2b889f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 342
impact: liveness
action: Set a voucher signer whose account has no real code, and replace it with setVoucherSigner before that account
  takes real code.
evidence_level: source
checks:
- id: voucher-recover
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 134
  - 138
  has: ECDSA.tryRecover(MessageHashUtils.toEthSignedMessageHash(voucherHash(who)), sig)
  says: the voucher is recovered with ECDSA from a hash bound to this chain and contract
  for:
  - evidence-1
  - what
- id: voucher-compare
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  line: 137
  has: rec == voucherSigner
  says: only the stored voucher signer is accepted
  for:
  - evidence-1
  - what
- id: voucher-zero
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  line: 135
  has: if (voucherSigner == address(0) || sig.length != 65) return false;
  says: no signature is accepted while the signer is unset
  for:
  - what
- id: voucher-hash
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 130
  - 132
  has: keccak256(abi.encode(block.chainid, address(this), who))
  says: a voucher is bound to this chain, this contract and the minter
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 193
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: an empty recovery answer is an invalid signature
  for:
  - justification
  - what
- id: setter-signer
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  line: 214
  has: function setVoucherSigner(address s) external onlyOwner { voucherSigner = s;
  says: the owner replaces the voucher signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-validator
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 260
  - 263
  has: transferValidator = validator;
  says: setTransferValidator writes the transfer validator, not the signer
  for:
  - notes
- id: update-hook
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 264
  - 270
  has: ITransferValidator(transferValidator).validateTransfer(msg.sender, from, to, tokenId);
  says: the transfer validator is used only by the transfer hook
  for:
  - notes
- id: mint-uses
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 160
  - 162
  has: allowlisted[msg.sender] || hasVoucher(msg.sender, sig)
  says: the mint checks the voucher in the same call, with an on-chain allowlist as an alternative
  for:
  - what
- id: phase-check
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  line: 161
  has: require(allowlistActive(), "allowlist closed");
  says: the allowlist mint reverts while the phase is off
  for:
  - notes
- id: phase-setter
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 208
  - 211
  has: allowlistEnabled = enabled_;
  says: the owner opens the allowlist phase
  for:
  - action
  - what
- id: allowlisted-setter
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  lines:
  - 215
  - 217
  has: allowlisted[who[i]] = allowed;
  says: the owner admits a wallet without a signature
  for:
  - notes
- id: pay-treasury
  source: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  file: src/ImdCets.sol
  line: 172
  has: payToken.safeTransferFrom(to, treasury, cost);
  says: mint payments go from the minter to the treasury in the same call
  for:
  - notes
- id: signer-state
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: voucherSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no voucher signer is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: phase-state
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: allowlistActive()(bool)
  is: false
  says: the allowlist phase is off at the block
  for:
  - evidence-3
  - justification
  - what
- id: refuses-all
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: hasVoucher(address,bytes)(bool)
  args:
  - '0x5fd1abd3c8f8959dda65fbad5579f3b4ec413971'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  is: false
  says: with the signer unset every signature is refused
  for:
  - notes
- id: mint-reverts
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: mintWithVoucher(uint256,bytes)
  args:
  - 1
  - 0x
  from: '0x5fd1abd3c8f8959dda65fbad5579f3b4ec413971'
  reverts_with: allowlist closed
  says: an allowlist mint reverts while the phase is off
  for:
  - notes
- id: owner-call
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: owner()(address)
  is: '0x1ca0eb3171a881b21735dd1777659a86ae2b889f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x1ca0eb3171a881b21735dd1777659a86ae2b889f'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x1ca0eb3171a881b21735dd1777659a86ae2b889f'
  min: 1
  says: the owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: issued-call
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: issued()(uint256)
  is: 849
  says: 849 tokens are issued at the block
  for:
  - notes
- id: cap-call
  call: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: publicCap()(uint256)
  is: 1000
  says: the public cap is 1,000, so mints could still run
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: pay-balance
  call: '0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  is: 0
  says: the contract holds none of the payment token
  for:
  - notes
- id: no-1271
  selector: '0xb873f7b15ca5008a8694df01a6b35bd3147c01c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector is in the runtime code
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b873f7b1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ImdCets, verified, 13,483 bytes, not a proxy, holds nothing. The allowlist voucher path recovers
    with ECDSA and compares the result with the stored voucherSigner (line 137), which setVoucherSigner (line 214)
    replaces; the old note''s setTransferValidator writes transferValidator (line 262), a different slot read only
    by the transfer hook. At the block voucherSigner is zero and allowlistActive is false, so the path is dormant,
    but the owner 0x1ca0… (no code, nonce 46) can set both, so this is a dormant notice, not a removal. A voucher
    signer whose account takes real code is refused until replaced. PQ-17, INFORMATIONAL, liveness. Nothing of users''
    is locked: setAllowlisted admits a wallet without a voucher and the public mint needs none. The refuter agreed
    and added that setAllowlisted is owner-only per wallet, so PQ-19 does not apply.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hasVoucher compares ECDSA.tryRecover with the stored voucherSigner (line 137), setVoucherSigner replaces it, and the card states the dormancy it read: signer unset and allowlist phase off at the block, owner live to set both."
  claims: "0a8e2981935b0d7f4c69bba00ecf9f6105441b9d76f2fefdcc74994e7f0285fb"
related: []
---

## What happens

The allowlist mint takes a voucher from one stored key, the voucher signer, which the owner can replace. At this block the signer is unset and the allowlist phase is off; the owner can set both. A signer whose account takes real code is refused, so voucher mints fail until it is replaced.

## Evidence

- [hasVoucher](https://etherscan.io/address/0xb873f7b15ca5008a8694df01a6b35bd3147c01c2#code) recovers a voucher with ECDSA and accepts only the stored voucher signer.
- [setVoucherSigner](https://etherscan.io/address/0xb873f7b15ca5008a8694df01a6b35bd3147c01c2#code) replaces that key; the owner that calls it is an account with no code.
- The [contract](https://etherscan.io/address/0xb873f7b15ca5008a8694df01a6b35bd3147c01c2#readContract) reports no voucher signer and the allowlist phase off at this block.

## Reviewer notes

### Mechanism

mintWithVoucher (line 160) requires allowlistActive() (line 161), then allowlisted[msg.sender] || hasVoucher(msg.sender, sig) (line 162). hasVoucher (lines 134-138) returns false while voucherSigner is zero; otherwise it recovers the eth-signed voucherHash(who) with ECDSA.tryRecover and accepts it only when the address equals voucherSigner (line 137). voucherHash (line 131) is keccak256 over chainid, this address and the minter. tryRecover reads an empty ecrecover answer as RecoverError.InvalidSignature (ECDSA.sol lines 191-192), so a signer whose account has real code makes hasVoucher false and the mint reverts 'not allowlisted'. setVoucherSigner (line 214) is the only writer of voucherSigner, onlyOwner. setTransferValidator (lines 260-263) writes transferValidator, which _update (lines 264-270) uses for the transfer hook. At the block voucherSigner() is 0x0 and allowlistActive() is false, so no signature is accepted today. owner() is 0x1ca0eb3171a881b21735dd1777659a86ae2b889f, an account with no code and nonce 46; setVoucherSigner and setAllowlistPhase (lines 208-211) are onlyOwner, so it can set a key and open the phase. setAllowlisted (lines 215-217) admits a wallet without a signature. issued is 849 of 1,000, so mints could still run. It holds 0 ETH and 0 pay tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: setTransferValidator replacing the signer, as the old note said: it writes transferValidator (line 262), read only by _update's transfer hook (line 267).
- Ruled out: an ERC-1271 path: hasVoucher takes only 65-byte signatures (line 135) and uses ECDSA alone; no isValidSignature selector is in the code.
- Ruled out: a signature re-checked after another party relied on it: the voucher is checked in the same call that mints (line 162).
- Ruled out: a fixed gas amount: tryRecover forwards all gas.
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only real code stops a voucher (no replay of this contract is listed).
- Ruled out: something failing with nobody migrating: no signer is set, so no signature is checked at all.
- Ruled out: the path being closed for good: the owner is an account with no code and nonce 46, and both setters are onlyOwner.
- Ruled out: the voucher being the only way in: setAllowlisted (lines 215-217) admits a wallet without a signature.
- Ruled out: a signed shortcut the minter loses: the minter calls the mint directly and only attaches the team's voucher.
- Ruled out: funds here: 0 ETH and 0 of the pay token at the block; mint payments go to the treasury in the same call (line 172).
- Ruled out: a direct call by the key holder that admits a wallet: setAllowlisted is onlyOwner, so the signer cannot admit one itself.
- Ruled out: the key holder: the signer is unset, so there is none to name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
