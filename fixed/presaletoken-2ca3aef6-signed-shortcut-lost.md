---
id: presaletoken-2ca3aef6-signed-shortcut-lost
format: 2
title: AUREX holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  name: PresaleToken
  code: verified
  code_url: https://etherscan.io/address/0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8#code
  copies: 8
  family: 02df7e68b98cac347426f0c099fc19d8
  upgradeable: 'no'
  admin: '0x0604c3d19dcf495af69f93dd60a24ac810f7bf9a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve from the holder's own account instead of signing a permit once that account takes real code.
evidence_level: source
checks:
- id: token-name
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: name()(string)
  is: AUREX
  says: the token's on-chain name is AUREX
  for:
  - what
- id: supply
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1e27 base units
  for:
  - whose
- id: permit-sel
  selector: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: permit-ecdsa
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000008b82b0f6a48060bde82500653e6ee64f271123900000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner(recovered, owner) when it is
    not the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - what
- id: approve-direct
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve called directly by a holder succeeds without a signature, even with transfers off
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfers-off
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: transfersEnabled()(bool)
  is: 'false'
  says: transfers are not enabled at the block
  for:
  - what
- id: presale-token
  call: '0xf6ffb0e84832b570fea96a3ca3e1ece07e7e0e31'
  fn: token()(address)
  is: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  says: the presale contract sells this token
  for:
  - what
- id: presale-sold
  call: '0xf6ffb0e84832b570fea96a3ca3e1ece07e7e0e31'
  fn: totalTokensSold()(uint256)
  is: '0'
  says: the presale has sold no tokens
  for:
  - what
- id: bal-presale
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf6ffb0e84832b570fea96a3ca3e1ece07e7e0e31'
  is: '300000000000000000000000000'
  says: the presale (presaleContract()) holds 30% of the supply
  for:
  - whose
- id: bal-treasury
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c1fd304457451618c2eb72766cba306de6bb20d'
  is: '250000000000000000000000000'
  says: the treasury (treasury()) holds 25%
  for:
  - whose
- id: bal-vesting
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2bd1f5c5ba8741f181c2f21f9431c884a6200a13'
  is: '100000000000000000000000000'
  says: team vesting (teamVesting()) holds 10%
  for:
  - whose
- id: bal-lock
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc94035fd5f5beb9b7db9759b511b1bf707b48914'
  is: '200000000000000000000000000'
  says: the liquidity lock (liquidityLock()) holds 20%
  for:
  - whose
- id: bal-team
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e8198400f7333093cb4ffb84a42d63d235ab54b'
  is: '100000000000000000000000000'
  says: the team wallet (teamWallet()) holds 10%
  for:
  - whose
- id: bal-marketing
  call: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4fd1d5edbd872a2aa107d8dea5cc73bace925d51'
  is: '50000000000000000000000000'
  says: marketing (marketing()) holds 5%; with the five above, the whole supply
  for:
  - whose
- id: src-name
  source: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  file: contracts/PresaleToken.sol
  line: 10
  has: contract PresaleToken is ERC20, ERC20Burnable, ERC20Permit, Ownable
  says: the verified contract is PresaleToken with OpenZeppelin's permit
  for:
  - name
- id: src-recover
  source: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit recovers with ECDSA and reverts unless the signer is the holder
  for:
  - evidence-1
- id: src-approve
  source: '0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ca3aef6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AUREX (unverified): permit accepts only the holder''s ECDSA signature, direct approve stays open;
    INFORMATIONAL PQ-19, candidate on bytecode; transfers off and presale unsold, supply with the team''s addresses.
    Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified PresaleToken inherits OZ ERC20Permit: permit recovers with ECDSA and reverts unless the holder (ERC20Permit.sol 59-62); approve needs no signature (ERC20.sol 120-123); no ERC-1271"
  claims: "e4c6fe3475bef826dd4857a1b1ffa641e07de6195978c90a5997af8e85ca7859"
related: []
---

## What happens

The AUREX token sets an allowance through permit when the holder signs with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works by a direct call. Transfers are not enabled yet and its presale has sold nothing.

## Evidence

- On the [contract](https://etherscan.io/address/0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8#code), permit with a signature from another key reverts with the recovered and the holder's addresses.
- On the [contract](https://etherscan.io/address/0x2ca3aef67c736f7d8db5cb2414224eaadf3683f8#code), approve called directly by a holder returns true.

## Reviewer notes

### Mechanism

Verified source PresaleToken (OpenZeppelin ERC20Permit, ERC20Permit.sol lines 59-62). permit (0xd505accf) rebuilds the EIP-712 digest (domain AUREX, version 1, chain 1, this address) and recovers the signer through a STATICCALL to the ecrecover precompile that forwards all gas; a mismatch reverts with ERC2612InvalidSigner(recovered, owner), the OpenZeppelin ERC20Permit error, shown by a call with a foreign signature. The code holds no ERC-1271 selector, so a holder with real code has no signed path. approve (0x095ea7b3) takes no signature and succeeds from any account even while transfersEnabled is false. At the block the whole supply of 1e27 sits with the token's own allocation addresses (presale, treasury, team vesting, liquidity lock, team wallet, marketing), and the presale named by presaleContract() points back at this token and has sold nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x10dc forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a retired copy: the dossier records no call in the 90 days to the block and 7 other addresses run this code, but the owner key is live (52 transactions) and the presale wired to this token is neither paused nor ended, so this address is not shown retired; a reader may judge otherwise.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
