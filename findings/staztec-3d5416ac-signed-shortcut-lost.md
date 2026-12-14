---
id: staztec-3d5416ac-signed-shortcut-lost
format: 2
title: stAZTEC holders lose the permit signature once their account has real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed shortcut, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  name: StAztec
  label: 'Olla: stAZTEC Token'
  code: verified
  code_url: https://etherscan.io/address/0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e#code
  copies: 2
  family: 0ec5f79416dd7ef9e73e1d75c0e46016
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders in a transaction before moving their account to real code; the permit signature
  stops working then.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - evidence-2
- id: permit-recover
  source: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-owner
  source: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  file: ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  file: ERC20.sol
  lines:
  - 120
  - 123
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance in a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: staztec-permit
  source: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  file: StAztec.sol
  line: 14
  has: contract StAztec is ERC20Permit, IStAztec {
  says: this token is the OpenZeppelin permit token
  for:
  - what
- id: ecrecover
  source: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  file: ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called with all gas
  for:
  - notes
- id: no-1271
  bytecode: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: mint-vault
  source: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  file: StAztec.sol
  lines:
  - 48
  - 50
  has: if (msg.sender != OLLA_VAULT) revert StAztec__Unauthorized();
  says: only the vault named in the code can mint
  for:
  - what
- id: vault
  call: '0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e'
  fn: OLLA_VAULT()(address)
  is: '0x87f90694672b71f03385a6a931632a68f13a7685'
  says: the minting vault is set to a contract
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for an account with real code and still recovers a 7702 delegation
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3d5416ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StAztec is an OpenZeppelin ERC-20 permit token: permit recovers the holder with ECDSA (ERC20Permit.sol
    59-60) and approve sets the same allowance without a signature (ERC20.sol 120-123); neither ERC-1271 selector
    is in the code. PQ-19, INFORMATIONAL from LOW: a holder loses only the signed shortcut, by moving its own account
    to real code, and a direct approve still works. The token''s supply is zero at the block and its only minter,
    the OLLA vault 0x87f90694, is paused, so the card states the dormancy. Refuter agreed with no objection; it
    found the family''s recorded replay passes under the change too, which is why no replay is cited.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder (ERC20Permit.sol 59-60), approve is the direct twin (ERC20.sol 120-123), no ERC-1271 selector is in the code, and totalSupply is 0 at the block"
  claims: "76ddb4ac45193254e6f9455f028e1789b5aaadfd0d719f9714ab3594f2558efc"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-ran clean: OZ ECDSA.recover must equal the holder named (ERC20Permit.sol:59-60), no 1271 selector in 3,749 bytes, and direct approve (ERC20.sol:120-123) survives; supply 0 as the card says"
  claims: "76ddb4ac45193254e6f9455f028e1789b5aaadfd0d719f9714ab3594f2558efc"
related: []
---

## What happens

stAztec is an ERC-20 token with a permit: a holder approves a spender by signature instead of a transaction. A holder whose account has real code loses that signature but can still approve in a transaction; an EIP-7702 delegation still works. Only its vault may mint it; supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x3d5416ac3b3c1c45a152190fe6311b631aaa5f6e#code) lets the holder set the same allowance in a transaction, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 digest with the holder named in the call, consumes that holder's nonce and recovers the signer with ECDSA.recover (line 59), which calls the ecrecover precompile (ECDSA.sol, line 190). It reverts unless the recovered address equals the holder (line 60). approve (ERC20.sol, line 120) sets the caller's own allowance with no signature. The token inherits both through ERC20Permit (StAztec.sol, line 14). Under EIP-8151 the precompile returns nothing for an account with real code, so that account's permit reverts with ECDSAInvalidSignature; a 7702 delegation still recovers. The code never asks the holder's account: neither ERC-1271 selector is in the runtime code. At the block the token's total supply is zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path for holders with real code: neither ERC-1271 isValidSignature selector is in the runtime code, and permit has no branch that asks the holder's account.
- Ruled out: a gas amount fixed in the code: the ECDSA library calls the precompile with all gas (ECDSA.sol, line 190), so the extra 3,100 gas of the change does not fail this call; the replay the study recorded for this code passes today and under the change, but it calls another contract (0x561c7cff...), never this address, so it is not cited.
- Ruled out: another signed function left out: permit is the only function in the verified source that recovers a signature; mint, burn and spendAllowance are vault-only and take none.
- Ruled out: an address out of use: it runs the token's own verified code, not an implementation or a retired copy; its total supply is zero at the block, and that is stated on the card rather than used to drop it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
