---
id: aloeblend-c022e75e-signed-shortcut-lost
format: 2
title: Aloe Blend USDC/WETH vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  name: AloeBlend
  code: verified
  code_url: https://etherscan.io/address/0xc022e75e6b69f5283dae373fa16cefbbec027360#code
  copies: 2
  family: e11e5247aa3ac36556744a1a601a3216
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: name()(string)
  is: Aloe Blend USDC/WETH
  says: the token's name is Aloe Blend USDC/WETH
  for:
  - what
- id: recover
  source: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  file: AloeBlend.sol
  line: 147
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  file: AloeBlend.sol
  line: 149
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  file: AloeBlend.sol
  line: 151
  has: allowance[recoveredAddress][spender] = value;
  says: permit then sets the allowance
  for:
  - what
- id: deadline
  source: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  file: AloeBlend.sol
  line: 134
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the only guard before the recovery is the signer's own deadline
  for:
  - what
- id: approve-fn
  selector: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  file: AloeBlend.sol
  lines:
  - 77
  - 78
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ok-permit
  call: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xE76A323C0F4fea6eFADC3F1d469A514Ab7F8DA2F'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0623f13c94fcab68eb3ff1e79296979f7264ca14ed1b3eb4dc70f760b1651474'
  - '0x2a44f9b5bb221403af1f32b7c8b36d2f973f9b7eadc2de2c893424ca1febf830'
  is: ''
  says: a valid permit signed by a key without code goes through at the block
  for:
  - what
- id: bad-stub
  call: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xE76A323C0F4fea6eFADC3F1d469A514Ab7F8DA2F'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0623f13c94fcab68eb3ff1e79296979f7264ca14ed1b3eb4dc70f760b1651474'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: INVALID_SIGNER
  override:
    '0xe76a323c0f4fea6efadc3f1d469a514ab7f8da2f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a bad signature reverts even when the owner has code answering the ERC-1271 magic value
  for:
  - what
- id: approve-stub
  call: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0xe76a323c0f4fea6efadc3f1d469a514ab7f8da2f'
  is: 'true'
  override:
    '0xe76a323c0f4fea6efadc3f1d469a514ab7f8da2f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner with real code can approve directly
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: deposit-sim
  call: '0xc022e75e6b69f5283dae373fa16cefbbec027360'
  fn: deposit(uint256,uint256,uint256,uint256)(uint256,uint256,uint256)
  args:
  - '1000000000'
  - '1000000000000000000'
  - '0'
  - '0'
  from: '0x00000000000000000000000000000000000000b1'
  is:
  - '1000000000'
  - '1000000000'
  - '553766624285393657'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x91f358976a07987a193e9fc46542015599020667a36db67bed54015b63e1a848': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
        '0xeba46f3052a9644288efd6da7905a894fc980d2c9a8619f8d29b5b335a347495': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x0e16b2ea6361b621147e3665023e5bcda79cc74a4270f6e75c6b5b8b212c97dc': '0x0000000000000000000000000000000000000000000000ffffffffffffffffff'
        '0x1d34694781a9e63d38b96b0c481cc4484e71593f1b16c3c3a4b0d14bbbdabbd4': '0x0000000000000000000000000000000000000000000000ffffffffffffffffff'
  says: with token balances and allowances overridden for a test sender, a deposit at the block mints shares
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c022e75e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover only and must equal owner (AloeBlend.sol:147-151, no 1271 selector); approve (l.77) stays direct; path live: only deadline guard, valid permit passes at block"
  claims: "a199e53bcc5241f0c7fc50dc6da8a09cd796b7439047f0fc95bf1fed1b5ee74b"
related: []
---

## What happens

The Aloe Blend USDC/WETH vault token lets holders approve a spender by ECDSA-signed permit or direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Permit is live, with only a deadline guard; no shares exist at the block, but deposits still mint them.

## Evidence

- [permit](https://etherscan.io/address/0xc022e75e6b69f5283dae373fa16cefbbec027360#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xc022e75e6b69f5283dae373fa16cefbbec027360#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AloeBlend.sol, lines 125-155, Solmate ERC20) requires only that its deadline has not passed (line 134), recovers the signer with ecrecover (line 147), requires it to be non-zero and equal to the owner (line 149) and sets the allowance (line 151). approve (line 77) sets the caller's own allowance. Neither ERC-1271 selector is in the code. A valid permit signed by a key without code goes through at the block; a bad signature reverts with INVALID_SIGNER even when the owner has code answering the ERC-1271 magic value. totalSupply is 0 at the block, and a simulated deposit, with a test sender's balances and allowances overridden, mints shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code, and a bad signature still reverts when the owner's code answers the magic value.
- Ruled out: a pause or window in front of permit: the only check before the recovery is the signer's own deadline, and a valid signature passes at the block.
- Ruled out: a retired vault that nobody can enter: deposit has no pause flag, and a simulated deposit at the block mints shares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
