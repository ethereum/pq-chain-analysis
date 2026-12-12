---
id: ratorcoinreward-66bc1b51-rotate-signer-before-migrating
format: 2
title: RatorCoinReward claims stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only once the signer's account takes real code, and the owner can set a new signer before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  name: RatorCoinReward
  code: verified
  code_url: https://etherscan.io/address/0x66bc1b51679605a7e3783c38cc3d7735936112f3#code
  copies: 2
  family: 96b5cd9a1728db5fb48373dbba91fd71
  upgradeable: 'no'
  admin: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAuthorizedSigner before the signer account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: claim
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  lines:
  - 78
  - 88
  has: function claimReward(
  says: claimReward checks the nonce and the signature before marking the nonce used
  for:
  - evidence-1
  - what
- id: recover
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  line: 164
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  line: 151
  has: recoverSigner(ethSignedMessageHash, _signature) == authorizedSigner;
  says: the recovered address must equal the stored authorizedSigner
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  lines:
  - 86
  - 87
  has: revert SignerNotVerified();
  says: a signature from any other address reverts with SignerNotVerified()
  for:
  - evidence-1
  - justification
  - what
- id: enough
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  lines:
  - 90
  - 92
  has: revert NotEnoughAmount();
  says: a claim above the contract's reward-token balance reverts with NotEnoughAmount()
  for:
  - what
- id: pay
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  line: 96
  has: rewardToken.transfer(_receiver, _amount);
  says: an accepted claim transfers the reward token to the receiver
  for:
  - what
- id: setsigner
  source: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  file: contracts/Reward.sol
  lines:
  - 48
  - 51
  has: function setAuthorizedSigner(address _authorizedSigner) public onlyOwner {
  says: the owner can replace the signer at any time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: owner()(address)
  is: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
  says: the owner is 0x49ba...42a0
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
  is: 83
  says: the owner has sent 83 transactions
  for:
  - action
- id: ownernonce2
  nonce: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
  is: 65
  at: 26000000
  says: the owner had sent 65 transactions at block 26,000,000, so it is still active
  for:
  - notes
- id: signer
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: authorizedSigner()(address)
  is: '0xc1bdaeb2d5a7feb8486b8aab719ff7b38a16a3f7'
  says: the signer is 0xc1bd...a3f7
  for:
  - action
  - what
- id: signercode
  code: '0xc1bdaeb2d5a7feb8486b8aab719ff7b38a16a3f7'
  is: empty
  says: the signer account has no code
  for:
  - action
- id: paused
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: token
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: rewardToken()(address)
  is: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  says: the reward token is 0xa4ec...5b94
  for:
  - what
- id: tokenname
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: name()(string)
  is: Rator Coin
  says: the reward token is named Rator Coin
  for:
  - what
- id: tokenowner
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: owner()(address)
  is: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
  says: the reward token has the same owner, 0x49ba...42a0
  for:
  - whose
- id: bal
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  is: 0
  says: the contract holds 0 Rator Coin
  for:
  - evidence-3
  - what
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  is: 0
  says: the contract holds 0 ETH
  for:
  - notes
- id: supply
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: Rator Coin's supply is 1,000,000,000 tokens of 18 decimals
  for:
  - evidence-3
  - whose
- id: holderbal
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81b81e0feb65e1d89808c5c0b3efbcb498c429a9'
  is: '1000000000000000000000000000'
  says: 0x81b8...29a9 holds all 1,000,000,000 Rator Coin
  for:
  - evidence-3
  - whose
- id: mint
  logs: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000081b81e0feb65e1d89808c5c0b3efbcb498c429a9'
  from: 22604221
  to: 22604221
  count: 1
  has: 033b2e3c9fd0803ce8000000
  says: at its creation in block 22,604,221 the token minted its whole supply of 1,000,000,000 to 0x81b8...29a9
  for:
  - evidence-3
  - whose
- id: deployed
  code: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  is: empty
  at: 22604220
  says: the contract had no code at block 22,604,220
  for:
  - notes
- id: deployed2
  code: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  is: contract
  at: 22604221
  says: the contract has code from block 22,604,221
  for:
  - notes
- id: copyearlier
  code: '0xe3655ef86028a542770647eca23c9d210f9ac0c7'
  is: contract
  at: 22604220
  says: the copy already had code at block 22,604,220
  for:
  - notes
- id: copyowner
  call: '0xe3655ef86028a542770647eca23c9d210f9ac0c7'
  fn: owner()(address)
  is: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
  says: the copy's owner is the same 0x49ba...42a0
  for:
  - notes
- id: copysigner
  call: '0xe3655ef86028a542770647eca23c9d210f9ac0c7'
  fn: authorizedSigner()(address)
  is: '0xc1bdaeb2d5a7feb8486b8aab719ff7b38a16a3f7'
  says: the copy's signer is the same 0xc1bd...a3f7
  for:
  - notes
- id: copytoken
  call: '0xe3655ef86028a542770647eca23c9d210f9ac0c7'
  fn: rewardToken()(address)
  is: '0x8cb9f79090f7c8109ed6c55b6294b4a2a2cca8f2'
  says: the copy pays the token at 0x8cb9...a8f2
  for:
  - notes
- id: copytokenname
  call: '0x8cb9f79090f7c8109ed6c55b6294b4a2a2cca8f2'
  fn: name()(string)
  is: Rator Coin
  says: the copy's token is also named Rator Coin
  for:
  - notes
- id: copybal
  call: '0x8cb9f79090f7c8109ed6c55b6294b4a2a2cca8f2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3655ef86028a542770647eca23c9d210f9ac0c7'
  is: 0
  says: the copy holds none of its token
  for:
  - notes
- id: simzero
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: claimReward(address,uint256,bytes,string,uint256)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  - m
  - 1
  reverts_with: '0x3ee4df5f'
  says: a signature that recovers zero, as EIP-8151 returns for a signer with real code, reverts with SignerNotVerified()
  for:
  - evidence-1
  - justification
  - what
- id: simok
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: claimReward(address,uint256,bytes,string,uint256)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 0
  - '0x62cf201eee95f248256e3d0d8b8dd34776592e009656f4943eacbe701b9c315839012eacbb6a3d877b5f257b122023b4c051a01edb1c6c391a16aed5a75372f31b'
  - m
  - 1
  override:
    '0x66bc1b51679605a7e3783c38cc3d7735936112f3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: []
  says: the same claim signed by a test key set as signer succeeds
  for:
  - what
- id: simempty
  call: '0x66bc1b51679605a7e3783c38cc3d7735936112f3'
  fn: claimReward(address,uint256,bytes,string,uint256)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '0x46a6b8297a186f18c929c339fcd8a36053ed0a27b91b036e508dd3d2abd6ba74673f91bfad6261906a11905d7e4a09600b44d5ffe914bf0e4bf1e0143c84b6f61c'
  - m
  - 1
  override:
    '0x66bc1b51679605a7e3783c38cc3d7735936112f3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe008b5f9'
  says: a validly signed claim of one unit reverts with NotEnoughAmount(), because the contract holds no Rator Coin
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-66bc1b51, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RatorCoinReward: claims pay only when ECDSA recovers the stored signer 0xc1bd (no code); a zero
    recovery reverts SignerNotVerified(). The owner (EOA, nonce 83) can setAuthorizedSigner. Dormant: not paused,
    but holds 0 Rator Coin and 0 ETH, so any claim reverts NotEnoughAmount(); one account holds the whole supply
    (whose = operator). The owner can already cancel held claims (swap signer, pause, rescueTokens): a notice, not
    PQ-15. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Reward.sol and pinned reads confirm ECDSA-only claims, owner signer rotation, and a dormant zero-token path; no duplicate or equivalent user exit is present."
  claims: "e0a8b9574c56fe88e027dffc705607a9f8c11daf82cdf1d43cd891b3b10c19a4"
related: []
---

## What happens

It pays Rator Coin on claims signed with ECDSA by a stored signer key that the owner can replace. If that key's account takes real code, claims revert until the owner sets a new key; an EIP-7702 delegation keeps working. It holds no Rator Coin today, so claims above zero revert.

## Evidence

- [claimReward](https://etherscan.io/address/0x66bc1b51679605a7e3783c38cc3d7735936112f3#code) compares the ecrecover result with authorizedSigner; a zero recovery reverts with SignerNotVerified().
- [setAuthorizedSigner](https://etherscan.io/address/0x66bc1b51679605a7e3783c38cc3d7735936112f3#code) lets the owner, 0x49ba…42a0, an account without code, replace the signer at any time.
- [The contract](https://etherscan.io/address/0x66bc1b51679605a7e3783c38cc3d7735936112f3) holds 0 Rator Coin; all 1,000,000,000 sit in 0x81b8…29a9, the account the token minted its supply to.

## Reviewer notes

### Mechanism

claimReward (lines 78-98) requires the contract not paused and the nonce unused, then calls verify. verify (lines 135-152) hashes (receiver, amount, reward token, message, nonce) with the personal-sign prefix, recovers the signer with the ecrecover precompile (line 164) and compares it with the stored authorizedSigner (line 151); a mismatch reverts with SignerNotVerified() (lines 86-87). A recovery of zero, which EIP-8151 returns for a signer with real code, reverts the same way, as a simulated claim shows; the same claim signed by a test key set as signer succeeds. An accepted claim requires the contract's reward-token balance to cover the amount (lines 90-92), then transfers it to the receiver (line 96). At the block the contract is not paused, the signer is 0xc1bd…a3f7, an account without code, the owner is 0x49ba…42a0, an account without code that has sent 83 transactions (65 at block 26,000,000), and the reward token is Rator Coin at 0xa4ec…5b94. The contract holds none of it, so a claim above zero reverts with NotEnoughAmount() until someone sends it tokens: the path is dormant, not closed. The owner can replace the signer (setAuthorizedSigner, lines 48-51), the token (lines 53-57), pause it (lines 63-69) and take back its reward-token balance (rescueTokens, lines 71-76).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: verify only compares the ecrecover result with authorizedSigner (lines 151, 164).
- Ruled out: a fixed gas budget for the recovery: line 164 uses Solidity's built-in ecrecover, which forwards the remaining gas, so nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the contract sets its owner, token and signer in its constructor (lines 39-46) and was deployed at block 22,604,221.
- Ruled out: the copy at 0xe3655ef86028a542770647eca23c9d210f9ac0c7, which runs the same code, was deployed earlier, has the same owner and signer, pays a different Rator Coin token at 0x8cb9…a8f2 and holds none of it; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
