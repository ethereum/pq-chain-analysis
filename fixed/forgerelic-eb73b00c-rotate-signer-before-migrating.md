---
id: forgerelic-eb73b00c-rotate-signer-before-migrating
format: 2
title: Foorge Relic mints stop if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb73b00c63da05fefa171c603766bab088688939'
  name: ForgeRelic
  code: verified
  code_url: https://etherscan.io/address/0xeb73b00c63da05fefa171c603766bab088688939#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd00a76e74ff7340a57fcd856ec2ee78af3418b1f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new voucher signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0xeb73b00c63da05fefa171c603766bab088688939'
  file: src/ForgeRelic.sol
  line: 155
  has: return digest.recover(sig) == signer;
  says: the voucher signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: forge
  source: '0xeb73b00c63da05fefa171c603766bab088688939'
  file: src/ForgeRelic.sol
  line: 184
  has: require(_verify(v, sig), "bad signature");
  says: forge mints only when the voucher verifies
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xeb73b00c63da05fefa171c603766bab088688939'
  file: src/ForgeRelic.sol
  line: 104
  has: function setSigner(address s) external onlyOwner { signer = s; }
  says: the owner replaces the signer with a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xeb73b00c63da05fefa171c603766bab088688939'
  fn: owner()(address)
  is: '0xd00a76e74ff7340a57fcd856ec2ee78af3418b1f'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb73b00c63da05fefa171c603766bab088688939'
  fn: signer()(address)
  is: '0xd00a76e74ff7340a57fcd856ec2ee78af3418b1f'
  says: the stored voucher signer is the owner's account
  for:
  - action
  - evidence-2
- id: signercode
  code: '0xd00a76e74ff7340a57fcd856ec2ee78af3418b1f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: supply
  call: '0xeb73b00c63da05fefa171c603766bab088688939'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Relic has been minted at the block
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
- who: r-eb73b00c, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: the stored signer gates every mint, and the owner can replace it by a direct
    call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every mint needs the stored signer's voucher; the live owner replaces it by a direct call; nothing is minted at the block: PQ-17, INFORMATIONAL."
  claims: "9b600ba8a5e0a41e81c39dca2fc05a9246a3c529e8623d1a5403e538aaa43328"
related: []
---

## What happens

Foorge Relic mints an NFT only with a voucher that the stored signer key signs with ECDSA. If that key's account takes real code, every mint reverts until the owner sets a new signer; an EIP-7702 delegation keeps working. No Relic has been minted yet.

## Evidence

- [_verify](https://etherscan.io/address/0xeb73b00c63da05fefa171c603766bab088688939#code) compares the recovered voucher signer with the stored signer, and forge requires it.
- [setSigner](https://etherscan.io/address/0xeb73b00c63da05fefa171c603766bab088688939#code) lets the owner replace the signer; owner and signer are the same account, which has no code.

## Reviewer notes

### Mechanism

forge (ForgeRelic.sol lines 181-224) requires v.wallet == msg.sender and _verify(v, sig). _verify (lines 151-156) builds the EIP-712 digest of the MintVoucher and returns digest.recover(sig) == signer, using OpenZeppelin ECDSA, which calls the ecrecover precompile. signer is a storage variable set in the constructor and by setSigner (line 104, onlyOwner). At block 26,438,999 signer() and owner() both return 0xd00a76e74ff7340a57fcd856ec2ee78af3418b1f, an account with no code and nonce 2. If that account takes real code, recovery returns nothing, the comparison fails and forge reverts with 'bad signature' for every minter. The owner can still call setSigner from its own account (onlyOwner checks msg.sender, not a signature) and install a fresh key. totalSupply() is 0 and the ETH balance is 0 at the block: nothing has been minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verify has none (lines 151-156).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.
- Ruled out: a mint path without a voucher: forge is the only function that mints (it calls _mint at line 220); the owner functions only write scars, activity, price, URI and withdraw.
- Ruled out: a signature that another party holds and acted on: a voucher only lets its own wallet mint, and an unused voucher is not relied on by anyone else; this stays a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
