---
id: multirewardstimelocknontransferablepool-90390b63-signed-shortcut-lost
format: 2
title: SBREED holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  name: MultiRewardsTimeLockNonTransferablePool
  code: verified
  code_url: https://etherscan.io/address/0x90390b630afe8f86dcb9199ba847736ffd450ec1#code
  copies: 4
  family: 7d9c5ccd97c80bf521c3a4d44ed2f2a4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - what
- id: approve-fn
  selector: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 40
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 132
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - evidence-3
  - what
- id: bysig-fn
  selector: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 143
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 152
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 159
  has: return _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 137
  has: return _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegate
  for:
  - evidence-3
  - what
- id: non-transferable
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: contracts/MultiRewardsTimeLockNonTransferablePool.sol
  lines:
  - 22
  - 24
  has: revert("NON_TRANSFERABLE");
  says: transfers of the pool's shares revert, so the shares are non-transferable
  for:
  - what
- id: ecrecover
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no gas limit in the source
  for:
  - notes
- id: supply
  call: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: totalSupply()(uint256)
  is: 125972397582618632846983627
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: symbol()(string)
  is: SBREED
  says: the token's symbol is SBREED
  for:
  - what
- id: breed-balance
  call: '0x94e9eb8b5ab9fd6b9ea3169d55ffade62a01702e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  is: 0
  says: the pool holds no BREED, its deposit token, at the block
  for:
  - notes
- id: permit-approve
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance after the signature check
  for:
  - notes
- id: bysig-nonce
  source: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 158
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig consumes the recovered signer's nonce
  for:
  - notes
- id: deposit-token
  call: '0x90390b630afe8f86dcb9199ba847736ffd450ec1'
  fn: depositToken()(address)
  is: '0x94e9eb8b5ab9fd6b9ea3169d55ffade62a01702e'
  says: the pool's deposit token is BREED
  for:
  - notes
- id: breed-symbol
  call: '0x94e9eb8b5ab9fd6b9ea3169d55ffade62a01702e'
  fn: symbol()(string)
  is: BREED
  says: the deposit token's symbol is BREED
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-90390b63, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiRewardsTimeLockNonTransferablePool is an ERC-20 pool with a 125,972,397.58 SBREED supply
    at this address. A holder acts by ECDSA permit or delegateBySig, both of which recover with ECDSA and require
    the holder named in the call, with no ERC-1271 path; a holder whose account takes real code loses those signed
    paths, while approve and delegate act for msg.sender. Transfers revert as NON_TRANSFERABLE, so the permit allowance
    is inert here and delegateBySig is the live signed path; either way only a signed shortcut is lost and the direct
    call remains. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: use
    the direct delegate call once the account takes real code. Corrections to the author''s draft: none; the refuter
    agreed without objection. Ruled out: not a proxy and no upgrade, the address holds the supply (in use, 3 other
    copies run the code but are separate addresses), the signed paths are open (no pause or access control), ecrecover
    gets all gas.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA and require the named holder (draft-ERC20Permit.sol 55-56), no ERC-1271 selector is in the code, approve and delegate act for msg.sender, and the address holds the SBREED supply."
  claims: "5361f9f32943a5e955a974d5de28b66d50d1a5fc81638bc0dbe1c00bcf3fcfb5"
related: []
---

## What happens

The non-transferable SBREED token lets a holder set an allowance and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x90390b630afe8f86dcb9199ba847736ffd450ec1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x90390b630afe8f86dcb9199ba847736ffd450ec1#code) recovers the signer with ECDSA and delegates its votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x90390b630afe8f86dcb9199ba847736ffd450ec1#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 40) builds the EIP-712 digest, recovers the signer on line 55 and requires it to equal the owner on line 56 before setting the allowance. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 131) sets the caller's own allowance. delegateBySig (@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, line 143) recovers the signer on line 152, consumes its nonce on line 158 and delegates that signer's votes on line 159. delegate (line 136) delegates the caller's own votes. Nothing calls the holder's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns no address for an account with real code, so permit and delegateBySig revert for it; an EIP-7702 delegation still recovers. Transfers of the pool's shares revert (MultiRewardsTimeLockNonTransferablePool.sol lines 22-24), so the signed vote delegation is the live signed path; permit only sets an allowance that transfers cannot use.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls ecrecover directly with no gas cap.
- Ruled out: an unused or retired copy: the token has a supply at this address at the block (totalSupply 125972397582618632846983627 base units), so it is in use here; 3 other addresses run the same code, and the card is about this address alone.
- Ruled out: a funded pool: the deposit token BREED balance at this address is 0 at the block; the card does not claim funds are held and states the token's signature paths only.
- Ruled out: a proxy or implementation: the address is not a proxy and runs its own verified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
