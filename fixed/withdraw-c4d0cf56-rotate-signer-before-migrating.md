---
id: withdraw-c4d0cf56-rotate-signer-before-migrating
format: 2
title: The withdrawal signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops recovering, so withdrawals it signs fail until the owner
  replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  name: Withdraw
  code: verified
  code_url: https://etherscan.io/address/0xc4d0cf567f699252d4f2ab0aa918332933f21347#code
  copies: 3
  family: 4b665faf633a5cf4f4aca296a8ac25ed
  upgradeable: 'no'
  admin: '0x14bf7026c1e6114c4688a11a90f93bb0bc55f156'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Register a new signer with setSigner and disable the old key before that signer's account takes real code.
evidence_level: source
checks:
- id: call-site
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  line: 161
  has: _verifyAndConsumeSignature(msg.sender, tokenAddress, amount, recipient, feeAmount, deadline, signature);
  says: withdraw verifies the signature before it moves any tokens
  for:
  - what
- id: guards
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  lines:
  - 357
  - 359
  has: if (deadline < block.timestamp) revert SignatureExpired(deadline); uint256 currentNonce = _nonces[caller];
    bytes32 structHash = _hashWithdraw(caller, token, amount, recipient, feeAmount, currentNonce, deadline);
  says: the deadline, the caller's nonce and the EIP-712 hash are set before recovery
  for:
  - notes
- id: typehash
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  line: 22
  has: Withdraw(address caller,address token,uint256 amount,address recipient,uint256 fee,uint256 nonce,uint256
    deadline)
  says: the signed struct names the caller, token, amount, recipient, fee, nonce and deadline
  for:
  - notes
- id: recovery
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  line: 360
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: the withdrawal recovers the signer from the request's ECDSA signature
  for:
  - justification
  - what
- id: stored-signer
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  line: 361
  has: if (!isSigner[signer]) revert InvalidSigner(signer);
  says: the recovered address must be a stored signer or the call reverts
  for:
  - what
- id: signer-map
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  line: 58
  has: mapping(address => bool) public isSigner;
  says: the trusted signers are a mapping the contract stores
  for:
  - notes
- id: setter
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  lines:
  - 218
  - 222
  has: function setSigner(address signer, bool allowed) external onlyOwner { _requireAddress(signer); isSigner[signer]
    = allowed; emit SignerUpdated(signer, allowed); }
  says: setSigner, owner-only, writes a signer's entry in that mapping
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfers
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: src/Withdraw.sol
  lines:
  - 170
  - 171
  has: token.safeTransferFrom(msg.sender, recipient, netAmount); if (feeAmount > 0) token.safeTransferFrom(msg.sender,
    feeCollector, feeAmount);
  says: the withdrawal moves the caller's tokens to the recipient and the fee to the collector
  for:
  - what
  - whose
- id: empty-recovery
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: a recovery that yields no address is treated as an invalid signature
  for:
  - justification
  - what
- id: invalid-revert
  source: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: an empty recovery reverts the call with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: owner
  call: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  fn: owner()(address)
  is: '0x14bf7026c1e6114c4688a11a90f93bb0bc55f156'
  says: the owner that can call the setter is the Safe 0x14bf7026
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-owner
  call: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  data: '0x31cb610500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x14bf7026c1e6114c4688a11a90f93bb0bc55f156'
  is: 0x
  says: setSigner runs for the owner without reverting
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-stranger
  call: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  data: '0x31cb610500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts OwnableUnauthorizedAccount for any other caller
  for:
  - evidence-3
- id: safe-threshold
  call: '0x14bf7026c1e6114c4688a11a90f93bb0bc55f156'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner Safe executes with one signature
  for:
  - action
- id: safe-owner
  call: '0x14bf7026c1e6114c4688a11a90f93bb0bc55f156'
  fn: getOwners()(address[])
  is:
  - '0x3892ca9e953ccf557321386440302b73a82d5148'
  says: the Safe's only owner is 0x3892ca9e
  for:
  - action
- id: safe-owner-nonce
  nonce: '0x3892ca9e953ccf557321386440302b73a82d5148'
  min: 1
  says: the Safe's owner is an account that has sent transactions
  for:
  - action
- id: signer-set
  call: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  fn: isSigner(address)(bool)
  args:
  - '0xd7921f1fdc35bf100635c3f3996b5f52666bab20'
  is: true
  says: isSigner is true for the address the real signature recovers
  for:
  - evidence-2
- id: signer-code
  code: '0xd7921f1fdc35bf100635c3f3996b5f52666bab20'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xd7921f1fdc35bf100635c3f3996b5f52666bab20'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: signer-slot
  storage: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  slot: '0xa8092d9e647ef3166912d4d42c0364a941624e7ce9fc05a11ac90899634eecaa'
  is: 1
  says: the isSigner entry for 0xd7921f1f is set at the block
  for:
  - notes
- id: no-1271
  selector: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point to ask a signer with code
  for:
  - notes
- id: replay
  call: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  data: '0x35fa80d40000000000000000000000009d70bae2944ffa477f37bae227fd981e6eb31982000000000000000000000000000000000000000000000007777434de5c915f1d0000000000000000000000009144f0c03971b6852cf6e5521035b3f8047f1cc60000000000000000000000000000000000000000000000006b576da35bc95f1d000000000000000000000000000000000000000000000000000000006a8c78a700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041378b7f9e989dcc55a98507561a371b2f28bd0f49fe8cebb688872c1e20e8dbaf718e45c5e159fab9957c49574515d4b4a09f7a3af33fa0a5899958ea648667881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5b0d41c32ae42c9290c4f0ff3fe37df164909355'
  at: 25826387
  is: '0x0000000000000000000000000000000000000000000000070c1cc73b00c800000000000000000000000000000000000000000000000000006b576da35bc95f1d'
  says: the real signature returns the net amount and the fee at the block before
  for:
  - evidence-2
  - what
- id: replay-cleared
  call: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  data: '0x35fa80d40000000000000000000000009d70bae2944ffa477f37bae227fd981e6eb31982000000000000000000000000000000000000000000000007777434de5c915f1d0000000000000000000000009144f0c03971b6852cf6e5521035b3f8047f1cc60000000000000000000000000000000000000000000000006b576da35bc95f1d000000000000000000000000000000000000000000000000000000006a8c78a700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041378b7f9e989dcc55a98507561a371b2f28bd0f49fe8cebb688872c1e20e8dbaf718e45c5e159fab9957c49574515d4b4a09f7a3af33fa0a5899958ea648667881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5b0d41c32ae42c9290c4f0ff3fe37df164909355'
  at: 25826387
  reverts_with: '0xbf18af43000000000000000000000000d7921f1fdc35bf100635c3f3996b5f52666bab20'
  override:
    '0xc4d0cf567f699252d4f2ab0aa918332933f21347':
      stateDiff:
        '0xa8092d9e647ef3166912d4d42c0364a941624e7ce9fc05a11ac90899634eecaa': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: clearing the signer bit makes the same call revert naming 0xd7921f1f
  for:
  - evidence-2
  - what
- id: tx1
  tx: '0x9650f1adbb7dee2c59798f3a6a118a40bd8e08ba462174d094c29d5505fce0f3'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the real transaction that carried the withdrawal succeeded
  for:
  - evidence-1
- id: withdrawal-event
  logs: '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  topic: '0x378f9d375cd79e36c19c26a9e57791fe7cd5953b61986c01ebf980c0efb92801'
  from: 25826388
  to: 25826388
  topics:
  - '0x0000000000000000000000005b0d41c32ae42c9290c4f0ff3fe37df164909355'
  - '0x0000000000000000000000009144f0c03971b6852cf6e5521035b3f8047f1cc6'
  - '0x0000000000000000000000009d70bae2944ffa477f37bae227fd981e6eb31982'
  count: 1
  says: the contract emitted its withdrawal event for that caller and recipient
  for:
  - evidence-1
- id: user-tokens
  logs: '0x9d70bae2944ffa477f37bae227fd981e6eb31982'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25826388
  to: 25826388
  topics:
  - '0x0000000000000000000000005b0d41c32ae42c9290c4f0ff3fe37df164909355'
  - '0x0000000000000000000000009144f0c03971b6852cf6e5521035b3f8047f1cc6'
  count: 1
  says: the net tokens went from the caller to the recipient
  for:
  - evidence-1
  - what
  - whose
- id: fee-transfer
  logs: '0x9d70bae2944ffa477f37bae227fd981e6eb31982'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25826388
  to: 25826388
  topics:
  - '0x0000000000000000000000005b0d41c32ae42c9290c4f0ff3fe37df164909355'
  - '0x00000000000000000000000066f504691f175f613a6ab340bf696a89ca1800de'
  count: 1
  says: the fee went from the caller to the fee collector
  for:
  - evidence-1
  - what
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: ayni-balance
  call: '0x9d70bae2944ffa477f37bae227fd981e6eb31982'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  is: 0
  says: the contract holds no AYNI at the block
  for:
  - notes
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4d0cf567f699252d4f2ab0aa918332933f21347'
  is: 0
  says: the contract holds no USDT at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4d0cf56, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Withdraw: a PQ-17 migration notice, kept, rewritten from the verified Sourcify source after the contract
    was verified at 23:33Z today (the first draft, from decompiled code, was sent back). withdraw recovers the signer
    with ECDSA (src/Withdraw.sol:360) and requires a stored isSigner entry (line 361); setSigner (lines 218-222)
    is owner-only and the owner is the Safe 0x14bf7026… (threshold 1, one live owner), so the key can be replaced.
    The signer 0xd7921f1f has no code and nonce 0 at the block. A real withdrawal (0x9650f1ad…) and the state-override
    replay (signer bit cleared → InvalidSigner(0xd7921f1f)) both re-ran. The address holds no ETH, AYNI or USDT,
    and a withdrawal moves the caller''s own tokens, so impact is liveness. INFORMATIONAL, PQ-17. The fresh refuter
    agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the verified source and the chain: withdraw recovers with ECDSA and requires a stored isSigner entry, setSigner is owner-only under a 1-of-1 live Safe, the signer 0xd7921f1f has no code and nonce 0, a real withdrawal moved the caller's AYNI and fee, and the state-override replay with the signer bit cleared reverts InvalidSigner(0xd7921f1f). The loss is only for the signer's account moving to real code, and the owner can replace the key first, which is the PQ-17 notice."
  claims: "7e619bf5843a523d333d8b05989f05f8aa8c8e7fbbe330dd7a92e400bd5e8715"
related: []
---

## What happens

The contract moves the caller's own tokens to a recipient, and any fee to the fee collector, only after a stored signer signs the request. A signer whose account takes real code can no longer authorise a withdrawal, so requests it signs are refused until the owner replaces the key.

## Evidence

- A real withdrawal ([0x9650f1ad…](https://etherscan.io/tx/0x9650f1adbb7dee2c59798f3a6a118a40bd8e08ba462174d094c29d5505fce0f3)) moved the caller's AYNI and a fee to the fee collector, so its signer check passed.
- Cleared of 0xd7921f1f's signer bit, the same call reverts InvalidSigner(0xd7921f1f…), so that address is the one the signature recovers ([source](https://sourcify.dev/#/lookup/0xc4d0cf567f699252d4f2ab0aa918332933f21347)).
- setSigner, owner-only, writes the signer mapping: a stranger's call reverts and the owner's goes through ([source](https://sourcify.dev/#/lookup/0xc4d0cf567f699252d4f2ab0aa918332933f21347)).

## Reviewer notes

### Mechanism

withdraw (src/Withdraw.sol, lines 148-174) calls _verifyAndConsumeSignature (lines 348-363) with msg.sender, the token, amount, recipient, fee and deadline; that function checks the deadline, reads the caller's nonce and rebuilds the EIP-712 hash (type hash at line 22), then recovers the signer with ECDSA.recover (line 360) and requires isSigner[signer] (mapping at line 58) or reverts InvalidSigner (line 361). OpenZeppelin's tryRecover turns a precompile answer of address(0) into RecoverError.InvalidSignature (ECDSA.sol lines 190-193) and reverts ECDSAInvalidSignature (lines 276-277), so under EIP-8151 a signer whose account holds real code fails before the mapping is read. setSigner (lines 218-222, onlyOwner) writes isSigner[signer] = allowed; owner() is the Safe 0x14bf7026c1e6114c4688a11a90f93bb0bc55f156 with a threshold of one. The real withdrawal 0x9650f1ad… recovers 0xd7921f1fdc35bf100635c3f3996b5f52666bab20, whose account holds no code and has never sent a transaction at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 path: the recovered address is only looked up in isSigner (line 361) and never asked for a signature; the isValidSignature selector is absent from the code.
- Ruled out: An EIP-7702 delegation at the signer still recovers under the change; only real code at that account makes the precompile return nothing.
- Ruled out: The signer 0xd7921f1f holds no code and has never sent a transaction at the block, so its signatures recover today; isSigner is true and the owner's setSigner call runs.
- Ruled out: The owner is the Safe 0x14bf7026… with one owner and a threshold of one, and that owner has sent 256 transactions, so the setter is reachable.
- Ruled out: This address holds no ETH, AYNI or USDT at the block; a withdrawal moves the caller's own tokens, so a refused one leaves nothing stuck in the contract.
- Ruled out: Two other addresses run this code; the header's facts are this address's own.
- Ruled out: The last call in the 90-day read is the withdrawal 0x9650f1ad… in block 25,826,388, so the signed path is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
