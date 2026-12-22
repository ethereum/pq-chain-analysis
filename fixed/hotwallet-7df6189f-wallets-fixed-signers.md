---
id: hotwallet-7df6189f-wallets-fixed-signers
format: 2
title: Hotwallet 2-of-3 locks its funds if all three main signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Three keys fixed at deployment co-sign every payout; the funds lock only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  name: Hotwallet
  code: verified
  code_url: https://etherscan.io/address/0x7df6189fccb27ac8528f23f4bc36f9f23a705491#code
  copies: 2
  family: 7063f56dcd6dd70771f6e344c447ced8
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 49
impact: funds-locked
action: Move the funds to a new wallet with replaceable signers before the last of the three main signers takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  lines:
  - 352
  - 354
  has: address recoveredAddress = operationHash .toEthSignedMessageHash() .recover(signature);
  says: verifyMultiSig recovers the second signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: mapping
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 357
  has: require(isSignerMapping[recoveredAddress]
  says: verifyMultiSig only reads the mapping, to require a main signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: read-isigner
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 104
  has: return isSignerMapping[signer];
  says: isSigner only reads the mapping
  for:
  - evidence-2
  - justification
  - what
- id: distinct
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 358
  has: require(recoveredAddress != msg.sender
  says: the co-signer must differ from the caller
  for:
  - evidence-1
  - what
- id: onlymain
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 111
  has: require(isSigner(msg.sender)
  says: 'the caller must be a main signer: a storage lookup with no code test'
  for:
  - what
- id: three
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 37
  has: uint256 public constant ALLOWED_SIGNERS_COUNT = 3;
  says: the wallet has exactly three main signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setonce
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  lines:
  - 79
  - 83
  has: isSignerMapping[signer] = true;
  says: the constructor writes each main signer into the mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: outeth
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 281
  has: Address.sendValue(payable(toAddress), amount);
  says: sendMultiSig sends ETH out, after verifyMultiSig
  for:
  - justification
  - what
- id: outtok
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/Hotwallet.sol
  line: 315
  has: token.safeTransfer(toAddress, amount);
  says: sendMultiSigToken sends tokens out, after verifyMultiSig
  for:
  - justification
  - what
- id: uweth
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/UserWallet.sol
  line: 47
  has: Address.sendValue(payable(parentAddress), address(this).balance);
  says: a user wallet sends its ETH back to the wallet that created it
  for:
  - justification
  - what
- id: uwtok
  source: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  file: contracts/UserWallet.sol
  line: 35
  has: token.safeTransfer(parentAddress, forwarderBalance);
  says: a user wallet sends its tokens back to the wallet that created it
  for:
  - justification
  - what
- id: impl-slot
  storage: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: no proxy, no upgradeable implementation'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code holds no upgradeTo selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade-call
  selector: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code holds no upgradeToAndCall selector
  for:
  - evidence-2
  - justification
  - what
- id: safemode
  call: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  fn: safeMode()(bool)
  is: 'false'
  says: safe mode is off at the block
  for:
  - evidence-3
  - what
- id: signer-a
  call: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  fn: isSigner(address)(bool)
  args:
  - '0x99e51b89082bdbbd18a6ed7b77efd6321b4a28b6'
  is: 'true'
  says: 0x99e51b89 is a main signer
  for:
  - action
  - what
- id: code-a
  code: '0x99e51b89082bdbbd18a6ed7b77efd6321b4a28b6'
  is: empty
  says: that main signer has no code at the block
  for:
  - action
  - what
- id: signer-b
  call: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  fn: isSigner(address)(bool)
  args:
  - '0x24fb8971d918495dc122ef41b5bf72e32a2c5c6d'
  is: 'true'
  says: 0x24fb8971 is a main signer
  for:
  - what
- id: code-b
  code: '0x24fb8971d918495dc122ef41b5bf72e32a2c5c6d'
  is: empty
  says: that main signer has no code at the block
  for:
  - what
- id: tx
  tx: '0xd4848f1e4a8cdf2979b40381a2f67425489b43e17ef4189c65789bd7a6917ec2'
  to: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  ok: true
  says: a co-signed token transfer from this wallet succeeded
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7df6189fccb27ac8528f23f4bc36f9f23a705491'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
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
- who: r-7df6189f-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Hotwallet 0x7df6189f, verified source read at the block: the three main signer keys are written
    only in the constructor (Hotwallet.sol line 82) and no setter replaces them, so the root issue is wallets-fixed-signers,
    not rotate-signer; the contract has no proxy slot and no upgrade selector. The caller check (onlyMainSigner,
    line 111) has no code test, so a code-bearing signer can still call and the co-signature completes a transfer:
    the funds (about  at the block) lock only once all three signers'' accounts have real code, and the only exits
    need two signatures. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW, impact funds-locked
    for the operator''s own funds. One correction round: the first refuter showed the threshold is all three signers,
    not two, and that two evidence claims were unbacked; the card''s threshold, action and checks were corrected
    and a fresh refuter read it cold and agreed. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the three signer keys are written only in the constructor with no setter or upgrade, the caller check has no code test, and the exits need a second signature, so the lock needs all three coded."
  claims: "1a1aefb5d06d7c16f8b8e23d1da020760b10bc4117c08b2cf50866f70406767d"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: a main signer still submits the transfer (the caller check is a plain mapping lookup) and calls the co-signer''s account first, whose code vouches for the second signature; the payouts make general calls, so nothing else locks'
related: []
---

## What happens

Hotwallet is a 2-of-3 wallet: a main signer calls a transfer and a second signs with ECDSA for one of three fixed keys. It runs today. A signer with real code can still call but cannot sign (an EIP-7702 delegation still signs), and its key cannot be replaced; the funds lock when all three do.

## Evidence

- [verifyMultiSig](https://etherscan.io/address/0x7df6189fccb27ac8528f23f4bc36f9f23a705491#code) recovers the second signature with ECDSA, requires a main signer other than the caller, and never asks that account.
- [The constructor](https://etherscan.io/address/0x7df6189fccb27ac8528f23f4bc36f9f23a705491#code) writes the three main signers, the only write to that mapping; the code has no upgrade function or implementation slot.
- A co-signed token transfer ([tx](https://etherscan.io/tx/0xd4848f1e4a8cdf2979b40381a2f67425489b43e17ef4189c65789bd7a6917ec2)) from this wallet succeeded at block 26,182,026: the signed path is live.

## Reviewer notes

### Mechanism

verifyMultiSig (Hotwallet.sol 336-361) is called by sendMultiSig (263-283), sendMultiSigToken (295-317), addSubWalletSigner (189-209) and removeSubWalletSigner (219-238), each behind onlyMainSigner (110-113: isSigner(msg.sender), a storage lookup with no code test). It checks safeMode, the nonce and expiry, recovers the signature with ECDSA (352-354), requires the recovered address in isSignerMapping (357) and different from msg.sender (358). ECDSA.recover reverts when ecrecover returns address(0), so a signer with real code can no longer be the second signer; a code-bearing signer can still be the caller, since the caller check reads the mapping only and under EIP-8141 an account with code sends its own frame transaction. isSignerMapping is assigned only in the constructor (line 82); lines 81, 104 and 357 read it. The contract has no proxy (EIP-1967 slot zero), no upgrade selector, no admin or upgrade. Only sendMultiSig (281) and sendMultiSigToken (315) pay out: createUserWalletWithToken moves tokens into a new UserWallet it owns, and UserWallet.flushTokens and flush (UserWallet.sol 30-36, 46-48) return them. At the block safeMode is false, main signers 0x99e51b89 and 0x24fb8971 have no code, and a co-signed transfer succeeded at block 26,182,026: the path is live. With all three signers on real code no second signature recovers and the balance cannot move; with two, a code-bearing signer calls and the third signs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signer replacement: the only assignment to isSignerMapping is the constructor (line 82); the row's old root issue does not fit, so this card uses the fixed-signer wallet issue.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither isValidSignature selector is in the runtime code, and verifyMultiSig has no branch that asks the account.
- Ruled out: a lock once two signers have real code: the caller check (line 111) has no code test, so a code-bearing signer can still call and the third signs; the funds lock only when all three have real code.
- Ruled out: a fixed gas amount or a failure with nobody migrating: ECDSA forwards all gas to the precompile; the dossier's only replay is a transaction to the sibling 0xc4482d1e that fails on its sender's gas limit, that address's own row.
- Ruled out: a way out without two signatures: sendMultiSig and sendMultiSigToken are the only outflows (281, 315); the user-wallet functions move tokens between this address and wallets it owns, which send back.
- Ruled out: the sibling copy: 0xc4482d1e runs the same code and holds its own sender-gas row; this card is about 0x7df6189f alone.
- Ruled out: the third main signer: the private mapping cannot be listed and the constructor emits no event; it does not change the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
