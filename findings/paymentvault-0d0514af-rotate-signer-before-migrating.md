---
id: paymentvault-0d0514af-rotate-signer-before-migrating
format: 2
title: PaymentVault split deposits stop if the split signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the split signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  name: PaymentVault
  code: verified
  code_url: https://etherscan.io/address/0x0d0514af73179bec977071f26c17a6f4d39a1c83#code
  copies: 2
  family: dd2aff04d124907e8b255a7cc67fe918
  upgradeable: 'no'
  admin: '0x1ac46bb30da4aed4f652e72b892d7e17c21e2e10'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the split signer with setSplitSigner before that key's account takes real code.
evidence_level: source
checks:
- id: split-native
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 134
  - 141
  has: _useSplitAuth(address(0), auth, signature);
  says: depositNativeSplit requires the split approval
  for:
  - evidence-1
  - what
- id: split-token
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 146
  - 152
  has: _useSplitAuth(token, auth, signature);
  says: depositTokenSplit requires the split approval
  for:
  - what
- id: payout
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  line: 143
  has: _payoutNative(auth.to, auth.bps, msg.value);
  says: the split deposit is paid out at once to the listed recipients
  for:
  - what
- id: onekey
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  line: 41
  has: address public splitSigner;
  says: the signer is one stored address
  for:
  - what
- id: signerset
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 200
  - 201
  has: if (signer == address(0)) revert SignerNotSet();
  says: split deposits need a set signer
  for:
  - what
- id: compare
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 208
  - 210
  has: if (_recover(splitDigest(msg.sender, token, auth), signature) != signer) {
  says: the recovered address must equal splitSigner, else BadSignature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  line: 262
  has: address signer = ecrecover(digest, v, r, s);
  says: the approval is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  line: 263
  has: if (signer == address(0)) revert BadSignature();
  says: a zero recovery reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 331
  - 334
  has: splitSigner = signer;
  says: setSplitSigner replaces the split signer, onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 51
  - 54
  has: if (msg.sender != owner) revert NotOwner();
  says: onlyOwner admits the owner alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: plain-native
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 74
  - 77
  has: function depositNative(uint256 refId) external payable whenNotPaused {
  says: depositNative takes ETH without a signature
  for:
  - what
- id: plain-token
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 89
  - 95
  has: _pullToken(token, amount, refId);
  says: depositToken takes tokens without a signature
  for:
  - what
- id: owner
  call: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  fn: owner()(address)
  is: '0x1ac46bb30da4aed4f652e72b892d7e17c21e2e10'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1ac46bb30da4aed4f652e72b892d7e17c21e2e10'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x1ac46bb30da4aed4f652e72b892d7e17c21e2e10'
  is: 3
  says: the owner has sent 3 transactions
  for:
  - justification
- id: setter-owner
  call: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  data: '0x531015470000000000000000000000004ed5c9e891225f032d1d61107fd107366a2994b2'
  from: '0x1ac46bb30da4aed4f652e72b892d7e17c21e2e10'
  is: 0x
  says: setSplitSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: setter-dead
  call: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  data: '0x531015470000000000000000000000004ed5c9e891225f032d1d61107fd107366a2994b2'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x30cd7471'
  says: setSplitSigner from another account reverts NotOwner
  for:
  - action
- id: signer
  call: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  fn: splitSigner()(address)
  is: '0x4ed5c9e891225f032d1d61107fd107366a2994b2'
  says: the split signer is set at the block
  for:
  - what
- id: signerslot
  storage: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  slot: '0x2'
  is: '0x0000000000000000000000004ed5c9e891225f032d1d61107fd107366a2994b2'
  says: splitSigner sits in slot 2
  for:
  - what
- id: signerslot-before
  storage: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 25718886
  says: no split signer at block 25,718,886
  for:
  - notes
- id: signerslot-set
  storage: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  slot: '0x2'
  is: '0x0000000000000000000000004ed5c9e891225f032d1d61107fd107366a2994b2'
  at: 25718887
  says: the split signer is set at block 25,718,887
  for:
  - notes
- id: settx
  tx: '0xa8ead2e42e15f864df7046464cdf49beef94b81e970501bed5f93578b1fd7d39'
  to: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  ok: true
  says: the owner's transaction that set the split signer
  for:
  - notes
- id: signercode
  code: '0x4ed5c9e891225f032d1d61107fd107366a2994b2'
  is: empty
  says: the split signer has no code at the block
  for:
  - notes
- id: deploytx
  tx: '0xca98bfd0e06b8118bf404559f3230bd22bfdc51ccff990ea92bddbcb7f2e1bd3'
  to: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  ok: true
  says: the owner's transaction through the CREATE2 deployer that created the vault and set its owner
  for:
  - notes
- id: signernonce
  nonce: '0x4ed5c9e891225f032d1d61107fd107366a2994b2'
  is: 0
  says: the split signer has sent no transaction
  for:
  - notes
- id: paused
  call: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: no1271
  bytecode: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  has: 1626ba7e
  absent: true
  says: the vault never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  is: '0'
  says: the vault holds no ETH at the block
  for:
  - notes
- id: sweepsplit
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 303
  - 324
  has: function sweepTokenSplit(address token, address[] calldata to, uint256[] calldata bps)
  says: the owner can split the vault's ETH and token balances itself
  for:
  - what
- id: permit
  source: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  file: contracts/PaymentVault.sol
  lines:
  - 106
  - 107
  has: try IERC20Permit(token).permit(msg.sender, address(this), amount, deadline, v, r, s) {}
  says: the permit is the token's own check, and its failure is caught
  for:
  - notes
- id: not-yet
  code: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  is: empty
  at: 25718874
  says: no code at block 25,718,874
  for:
  - notes
- id: deployed
  code: '0x0d0514af73179bec977071f26c17a6f4d39a1c83'
  is: contract
  at: 25718875
  says: the vault was deployed at block 25,718,875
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
- who: r-0d0514af, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaymentVault 0x0d05: split deposits (depositNativeSplit/depositTokenSplit) pass only when ecrecover
    returns the one stored splitSigner (no code); a zero recovery reverts; no ERC-1271. The signer has no direct
    call for the same act (plain deposits keep funds; sweepSplit is owner-only and a different account), so PQ-17.
    Live: signer set, not paused. The owner (no code, 3 txs) can setSplitSigner (simulated). Not a retired copy
    (an earlier copy 0x6dba has no signer). whose empty. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed.
    No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm live split deposits require the stored signer's ecrecover approval and the owner can rotate it; PQ-17 fits, with no duplicate."
  claims: "934c31439d350fd180bae08642facd1bef507f94e9bb48d364b8891558be17d8"
related: []
---

## What happens

PaymentVault pays a deposit straight to listed recipients only with an approval signed by one stored key; that path is open. If that key's account takes real code, split deposits revert; an EIP-7702 delegation still works. Plain deposits need no signature, and the owner can split held funds.

## Evidence

- [depositNativeSplit](https://etherscan.io/address/0x0d0514af73179bec977071f26c17a6f4d39a1c83#code) reverts unless ecrecover returns the stored splitSigner; a zero recovery reverts.
- The owner, an account without code, can replace the key with [setSplitSigner](https://etherscan.io/address/0x0d0514af73179bec977071f26c17a6f4d39a1c83#code).

## Reviewer notes

### Mechanism

depositNativeSplit and depositTokenSplit (lines 134-155) call _useSplitAuth (197-211). It reads splitSigner, reverts SignerNotSet if it is zero, checks the deadline, the nonce and the split, marks the nonce used, then requires _recover(splitDigest(msg.sender, token, auth), signature) to equal splitSigner, else BadSignature. _recover (253-265) calls Solidity's ecrecover and reverts BadSignature on a zero result, so under EIP-8151 a split signer whose account has real code makes every split deposit revert (the nonce mark is undone with it). The payment is then paid out at once to the listed recipients (lines 143 and 154). splitSigner is one address in storage slot 2, set to 0x4ed5c9e8...94b2 at block 25,718,887 (slot read zero at 25,718,886); that key has no code and nonce 0 at the block. setSplitSigner (331-334) is onlyOwner; the owner 0x1ac46bb3...2e10 has no code, has sent 3 transactions, and a simulated setSplitSigner from it succeeds at the block. paused is false, so the path is live. depositNative and depositToken (74-77, 89-95) take payments without a signature, and the owner can split the vault's balance with sweepSplit and sweepTokenSplit (303-324). The vault holds 0 ETH at the block; its token balances were not listed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and _recover uses ecrecover only (lines 253-265).
- Ruled out: path closed or dormant: splitSigner is set and paused() is false at the block, so split deposits are open.
- Ruled out: a direct call by the key holder for the same act: the signer is not the owner and no function lets the signer approve a split by calling; plain deposits and the owner's sweepSplit are other acts.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards all gas; no gas amount is fixed in the code.
- Ruled out: the permit in depositTokenWithPermit (line 106) is the token's own recovery, wrapped in try/catch; it is not this vault's check.
- Ruled out: a proxy or clone: the scaffold found no proxy slots or DELEGATECALL; the address runs its own code, deployed at block 25,718,875 by the owner through the CREATE2 deployer 0x4e59b448.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
