---
id: ivtmultisigwallet-a88d3efc-wallets-fixed-signers
format: 2
title: IvtMultiSigWallet signers with real code cannot sign; none replaceable
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer moves its own account to real code; both are plain accounts today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  name: IvtMultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb#code
  copies: 68
  family: bd290a2a19e0714d22df1447d1a104d8
  upgradeable: 'no'
value:
  usd: 1787
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move tokens out by signed transfer before turning on safe mode, which ends signed transfers for good, or
  before a signer takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 358
  has: tempAddress = ecrecover(_msgHash, _v[i], _r[i], _s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 361
  has: require(signers[tempAddress] && (!signedAddresses[tempAddress]));
  says: the recovered address must be a stored signer, once
  for:
  - evidence-1
  - what
- id: req
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 369
  has: require(hasConfirmed >= required);
  says: at least required signatures
  for:
  - evidence-1
  - what
- id: setonly
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 255
  has: signers[_signers[i]] = true;
  says: signers are written in the constructor loop
  for:
  - justification
  - what
- id: owner
  storage: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  slot: '0x3'
  is: '0x0000000000000000000002000b6ff3f81aad4446e8ff329e6958f7e1891d3417'
  says: owner 0x0b6ff3f8..., safe mode off, required 2
  for:
  - action
  - what
- id: ownereoa
  code: '0x0b6ff3f81aad4446e8ff329e6958f7e1891d3417'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: safe1
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 296
  has: require(safeMode && signers[msg.sender] && signers[_safeAddress]);
  says: safe-mode confirmations check the caller, not a signature
  for:
  - justification
  - what
- id: safe2
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 312
  has: safeMode = true;
  says: the owner turns safe mode on
  for:
  - action
  - justification
- id: kill
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 307
  has: selfdestruct(safeAddress);
  says: enough confirmations send all ETH to one signer
  for:
  - what
- id: token
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 289
  has: require(instance.transfer(_destination, transactionValue));
  says: tokens leave only through the signed token transfer
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  is: '990000000000000000'
  says: holds 0.99 ETH
  for:
  - notes
- id: ctor
  tx: '0xf3671aa7b47c5f3772b22cd3782c10b3bc9d993fd662327d29ed8224dd5fd881'
  ok: true
  says: creation tx of this address; constructor args required 2, signers 0x7cd90e0b... and 0x27e078c8...
  for:
  - what
- id: sig1
  storage: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  slot: '0x15899a308f2b619cad84cd2bdc9d9bb9945e66ab3d23b255fd3ad5d6f83513d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signers[0x7cd90e0b...] is true
  for:
  - what
- id: sig2
  storage: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  slot: '0x0377661eb01a56565d1299412a5e68dea5bffabd9af723c95e7c93cc1a1772b5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signers[0x27e078c8...] is true
  for:
  - what
- id: c1
  code: '0x7cd90e0b6bd0c5b3c1470152180aa1400173d3e4'
  is: empty
  says: signer 1 is a plain account
  for:
  - justification
  - what
- id: c2
  code: '0x27e078c898d730fc8b9c7e2c8e492235dceaf29e'
  is: empty
  says: signer 2 is a plain account
  for:
  - justification
  - what
- id: n1
  nonce: '0x7cd90e0b6bd0c5b3c1470152180aa1400173d3e4'
  is: 3
  says: signer 1 has sent 3 transactions
  for:
  - notes
- id: n2
  nonce: '0x27e078c898d730fc8b9c7e2c8e492235dceaf29e'
  is: 0
  says: signer 2 has sent none
  for:
  - notes
- id: safeoff
  storage: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no safe address chosen
  for:
  - notes
- id: safeonly
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 338
  has: require(!safeMode && _destination != 0
  says: signed transfers refuse once safe mode is on
  for:
  - action
- id: del
  source: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  file: IvtMultiSigWallet.sol
  line: 303
  has: delete(signers[msg.sender]);
  says: confirmTransaction only removes a signer
  for:
  - notes
- id: no1271
  bytecode: '0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a88d3efc-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IvtMultiSigWallet: transfers need both of its two signers (0x7cd90e0b..., 0x27e078c8..., EOAs,
    fixed at deployment, required 2); ETH also leaves through safe mode by direct calls, but tokens lock once either
    signer takes real code, and turning safe mode on closes the signed transfers for good: funds-locked. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objections (signer list, safe-mode warning) were applied
    by the author; a second round agreed.'
related: []
---

## What happens

The owner relays ETH and token transfers that both signers stored at deployment, 0x7cd90e0b... and 0x27e078c8... (2 of 2), sign with ECDSA. Once either signer's account takes real code, tokens lock; an EIP-7702 delegation keeps working. ETH still leaves through safe mode.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xa88d3efc0661aebb9c7b67dc88633f945ea96dfb#code) recovers each signature with ecrecover and needs the stored number of distinct signers.

## Reviewer notes

### Mechanism

submitTransaction and submitTransactionToken (owner only) call verifySignatures, which recovers each signature with ecrecover (line 358), requires a stored signer (361) and at least required distinct ones (369); required is 2 at the block (slot 3). Signers are written only in the constructor (255). Safe mode: the owner calls activateSafeMode, then signers call confirmTransaction directly (msg.sender checked, no recovery); after required confirmations the contract selfdestructs, sending all ETH to one signer. Tokens have no such exit.

### Checks

- Header facts: this address alone, at block 26,438,999; 68 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verifySignatures has none and the code has no isValidSignature selector.
- Ruled out: a setter for signers: only the constructor writes them; confirmTransaction only deletes (line 303).
- Ruled out: a closed path: safe mode is off and no safe address is chosen at the block, so signed transfers are still open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
