---
id: bttstoken-8c65e992-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder moves to real code; that holder keeps plain transfer and approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c65e992297d5f092a756def24f4781a280198ff'
  name: BTTSToken
  code: verified
  code_url: https://etherscan.io/address/0x8c65e992297d5f092a756def24f4781a280198ff#code
  copies: 3
  family: c610d346f90731d4718b8e33e6566802
  admin: '0xe796ad819e32846a7f2b28288a23f682eb4da9b4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use plain transfer, approve and transferFrom once their accounts take real code; signed
  calls stop for them.
evidence_level: source
checks:
- id: recover-transfer
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 372
  has: require(tokenOwner != address(0) && tokenOwner == ecrecoverFromSig(self, keccak256(signingPrefix, hash),
    sig));
  says: signedTransfer requires the recovered signer to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-approve
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 400
  has: require(tokenOwner != address(0) && tokenOwner == ecrecoverFromSig(self, keccak256(signingPrefix, hash),
    sig));
  says: signedApprove requires the recovered signer to equal the holder named in the call
  for:
  - what
- id: recover-transferfrom
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 432
  has: require(spender != address(0) && spender == ecrecoverFromSig(self, keccak256(signingPrefix, hash), sig));
  says: signedTransferFrom requires the recovered signer to equal the spender named in the call
  for:
  - notes
- id: recover-approvecall
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 462
  has: require(tokenOwner != address(0) && tokenOwner == ecrecoverFromSig(self, keccak256(signingPrefix, hash),
    sig));
  says: signedApproveAndCall requires the recovered signer to equal the holder named in the call
  for:
  - notes
- id: ecrecover
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 283
  has: return ecrecover(hash, v, r, s);
  says: the signature is checked with the ecrecover precompile only
  for:
  - evidence-1
  - justification
  - what
- id: twin-transfer
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 322
  has: self.balances[msg.sender] = safeSub(self.balances[msg.sender], tokens);
  says: plain transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twin-approve
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 329
  has: self.allowed[msg.sender][spender] = tokens;
  says: plain approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: twin-transferfrom
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 337
  has: self.allowed[from][msg.sender] = safeSub(self.allowed[from][msg.sender], tokens);
  says: plain transferFrom spends the calling spender's allowance with no signature
  for:
  - action
- id: twin-approvecall
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 344
  has: self.allowed[msg.sender][spender] = tokens;
  says: plain approveAndCall sets the caller's own allowance with no signature
  for:
  - notes
- id: signed-guard
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 370
  has: require(self.transferable);
  says: the signed transfer runs only while transfers are enabled
  for:
  - what
- id: enable-transfers
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 243
  has: self.transferable = true;
  says: enableTransfers, owner only, sets the transfer flag to true
  for:
  - notes
- id: init-transferable
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 160
  has: self.transferable = transferable;
  says: the constructor sets the transfer flag
  for:
  - notes
- id: lock-guard
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 373
  has: require(!self.accountLocked[tokenOwner]);
  says: a locked account cannot use the signed transfer
  for:
  - notes
- id: lock-guard-plain
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 321
  has: require(!self.accountLocked[msg.sender]);
  says: the same lock blocks the plain transfer
  for:
  - notes
- id: pragma
  source: '0x8c65e992297d5f092a756def24f4781a280198ff'
  file: BTTSToken.sol
  line: 1
  has: pragma solidity ^0.4.18;
  says: the source is written for Solidity 0.4.18
  for:
  - notes
- id: transferable-read
  call: '0x8c65e992297d5f092a756def24f4781a280198ff'
  fn: transferable()(bool)
  args: []
  is: true
  says: transfers, plain and signed, are enabled at the block
  for:
  - what
- id: supply
  call: '0x8c65e992297d5f092a756def24f4781a280198ff'
  fn: totalSupply()(uint256)
  args: []
  is: 29508557000000000000000000
  says: tokens exist at the block, so holders use this address
  for:
  - notes
- id: lib-link
  bytecode: '0x8c65e992297d5f092a756def24f4781a280198ff'
  has: 739bb2eae0be24460a1f8292fb2c48c300f5622e64
  says: the token's code pushes the library address as a constant for its delegatecalls
  for:
  - evidence-2
- id: no1271-token
  bytecode: '0x8c65e992297d5f092a756def24f4781a280198ff'
  has: 1626ba7e
  absent: true
  says: the token's code holds no ERC-1271 selector
  for:
  - what
- id: lib-code
  code: '0x9bb2eae0be24460a1f8292fb2c48c300f5622e64'
  is: contract
  bytes: 13404
  says: the library the token calls is deployed at the block
  for:
  - evidence-2
- id: no1271-lib
  bytecode: '0x9bb2eae0be24460a1f8292fb2c48c300f5622e64'
  has: 1626ba7e
  absent: true
  says: the library's code holds no ERC-1271 selector
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c65e992, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Token holders whose accounts take real
    code lose the four signed calls; plain transfer, approve and transferFrom stay; live (transferable). The refuter
    agreed; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BTTSToken.sol 372/400/432/462 require ecrecover signer == named holder/spender; msg.sender twins at 318-348; transferable() true at block; no 1271 selector in token or library"
  claims: "7d17fc73b560338f6160b90bd7f3f875ad57f45743c2e206697a001cfcffd3dd"
related: []
---

## What happens

This token lets holders transfer or approve by an ECDSA signature anyone can submit, beside plain transfer and approve. A holder whose account takes real code loses the signed calls but keeps the plain ones; an EIP-7702 delegation still works. Transfers are on at the block.

## Evidence

- [signedTransfer](https://etherscan.io/address/0x8c65e992297d5f092a756def24f4781a280198ff#code) requires the ECDSA signer to be the named holder; plain transfer moves the caller's own balance.
- The token runs its calls in a fixed [library](https://etherscan.io/address/0x9bb2eae0be24460a1f8292fb2c48c300f5622e64#code) with no ERC-1271 check.

## Reviewer notes

### Mechanism

Every token function delegatecalls the library at a fixed address in the code. signedTransfer, signedApprove, signedTransferFrom and signedApproveAndCall each recover a 65-byte signature over a prefixed hash (ecrecoverFromSig, lines 265-284) and require it to equal the holder or spender named in the call (lines 372, 400, 432, 462). The direct twins take msg.sender: transfer (318-326), approve (327-332), transferFrom (333-341, the spender's own call), approveAndCall (342-348). Guards on the signed path: transferable (370, 398, 430, 460), written only at construction (160) and by the owner's enableTransfers (240-245), which sets it true; a per-account lock (373 etc.), set by minting with lockAccount while mintable (215-217) and cleared by the owner (224-229), which blocks the plain calls the same way (321, 328, 335, 343); a per-signature replay flag. No pause, window or cap.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither the token nor the library code holds the ERC-1271 selector.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards the gas the compiler gives (line 283).
- Ruled out: an unused implementation: the token has its own state set by its constructor; totalSupply() reads above zero at the block.
- Ruled out: a stored key to rotate: the recovered address is compared with the user named in the call, not with a stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
