---
id: payroll-c621efa5-entry-by-own-signature-only
format: 2
title: Payroll employers whose accounts take real code lose its signed funding call
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  name: Payroll
  code: verified
  code_url: https://etherscan.io/address/0xc621efa5243db10c1dc02029bbae3dacb0036d07#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53127719c4a3e24aeaa751a6e76055140db80593'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Whitelist an EOA or EIP-7702 funding wallet for each employer before its current account moves to real code.
evidence_level: source
checks:
- id: employer-sig
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 286
  has: _verifySignature(_hash, _v[1], _r[1], _s[1], _senderAddress, "Employer signature verification failed");
  says: disburse requires the recovered signer of the second signature to be the employer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 193
  has: return ecrecover(messageDigest, v, r, s);
  says: the signature check is a plain ecrecover
  for:
  - justification
  - what
- id: pull
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 234
  has: IERC20(_tokenAddress).safeTransferFrom(_senderAddress, address(this), _value);
  says: disburse pulls the employer's tokens into the pool
  for:
  - evidence-1
  - what
- id: relayer-only
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  lines:
  - 271
  - 280
  has: ) public onlyRelayer {
  says: only the relayer can call disburse
  for:
  - evidence-1
  - what
  - justification

- id: relayer
  call: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  fn: getRELAYER_ADDRESS()(address)
  args: []
  is: '0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee'
  says: the relayer at the block
  for:
  - what
  - justification

- id: relayer-code
  code: '0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee'
  is: empty
  says: the relayer is an account without code
  for:
  - what
- id: withdraw-signer
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 266
  has: _verifySignature(_hash, _v, _r, _s, signer, "Signature verification failed");
  says: withdraw checks the stored signer, not the employer
  for:
  - justification
- id: withdraw-employee
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 261
  has: require(whitelistEmployee[_receiverAddress], "Employee wallet is not whitelisted");
  says: withdraw pays only whitelisted employee wallets
  for:
  - whose
- id: withdraw-pays
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 223
  has: IERC20(_tokenAddress).safeTransfer(_receiverAddress, _value);
  says: the pool's tokens go out to the receiver of a withdrawal
  for:
  - whose
- id: whitelist
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  lines:
  - 74
  - 77
  has: function addToWhitelistEmployer(address _acc) public onlyWlAdmin {
  says: the whitelist admin can whitelist another employer wallet
  for:
  - action
- id: wladmin
  call: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  fn: getWLADMIN_ADDRESS()(address)
  args: []
  is: '0x53127719c4a3e24aeaa751a6e76055140db80593'
  says: the whitelist admin is set, the owner's account
  for:
  - action
- id: pull-line
  source: '0xc621efa5243db10c1dc02029bbae3dacb0036d07'
  file: src/Payroll.sol
  line: 234
  has: IERC20(_tokenAddress).safeTransferFrom(_senderAddress, address(this), _value);
  says: disburse pulls the employer's tokens into the pool and pays the relayer nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Payroll: disburse takes an employer''s tokens into the pool only with the employer''s own ECDSA signature
    (line 286; no ERC-1271), and only the relayer 0x2a38...b8ee, an account without code, sends it; 0.01 USDC held.
    PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209).
    Correction by the reader on the refuter''s unsure answer: an employer with code could still transfer tokens
    to the pool, and the leaf inserts are public, so whether such a deposit is credited depends on the operator''s
    off-chain signer; the card now claims only the loss of the signed disburse path (title, justification, what-1,
    what-2), which the checks show. Refuter otherwise agreed.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Payroll: disburse takes an employer's tokens into the pool only with the employer's own ECDSA signature (line 286; no ERC-1271), and only the relayer 0x2a38...b8ee, an account without code, sends it; 0.01 USDC held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Correction by the reader on the refuter's unsure answer: an employer with code could still transfer tokens to the pool, and the leaf inserts are public, so whether such a deposit is credited depends on the operator's off-chain signer; the card now claims only the loss of the signed disburse path (title, justification, what-1, what-2), which the checks show. Refuter otherwise agreed."
  claims: "30ff83ed494c05daa878ac23311ffe0b00d1e934b02d4e99b6a4cbd1949b4465"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relayer sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "d9c369093f8b9f2661b48ec2db0b7e1314df33d1ed818f2f89e93a391141ec33"
related: []
---

## What happens

This payroll pool takes in an employer's tokens through disburse, which checks the employer's ECDSA signature. The relayer sends it and earns nothing, so an employer whose account takes real code cannot vouch. Employees leave through withdraw by direct call.

## Evidence

- [disburse](https://etherscan.io/address/0xc621efa5243db10c1dc02029bbae3dacb0036d07#code) is relayer-only and requires the recovered ECDSA signer to equal the employer whose tokens it pulls in.

## Reviewer notes

### Mechanism

disburse (Payroll.sol, lines 271-289) is onlyRelayer (modifier lines 57-60; RELAYER_ADDRESS at the block is an account without code). It requires the employer to be whitelisted, recovers two signatures over keccak256(abi.encode(_nc)) with verifyHash, a plain ecrecover of the eth_sign digest (lines 184-194): the first must equal the stored signer, the second _senderAddress (line 286). _disburse then pulls _value of the token from _senderAddress with safeTransferFrom (line 234) and inserts the note commitments. Under EIP-8151 an employer with real code recovers nothing, so line 286 reverts. The relayer sends the call and earns nothing (disburse pulls the employer's tokens into the pool and pays the relayer nothing (checks relayer-only, pull-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Employees leave through withdraw (lines 250-269), which checks only the stored signer, not the employer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: no other function pulls an employer's tokens into the pool; transact, vaultDeposit and vaultReclaim are relayer-only and take nothing from employers.
- Ruled out: an ERC-1271 path: verifyHash calls ecrecover only and has no code-size branch (lines 184-194).
- Ruled out: the stored signer (setSigner, onlyOwner) is a separate stored-key notice; at the block it is the owner 0x53127719c4a3e24aeaa751a6e76055140db80593, an EIP-7702 delegated account.
- Ruled out: funds already in the pool: withdraw does not check the employer's signature, so nothing held depends on it.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
