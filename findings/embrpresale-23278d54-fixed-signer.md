---
id: embrpresale-23278d54-fixed-signer
format: 2
title: Presale refuses all vouchers if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key moves to real code; no function replaces it and buyers cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  name: EMBRPresale
  code: verified
  code_url: https://etherscan.io/address/0x23278d54f4256599766df648f27a0d576b3de8cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x185d14066f701f2db39b9bd96372c1a8ca039f29'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before reopening the sale, check that the voucher key's account has no real code; a new key needs a new
  contract.
evidence_level: source
checks:
- id: payable
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  line: 41
  has: function commit(bytes memory signature, uint min_allocation, uint max_allocation) payable public {
  says: 'commit is payable and has no caller restriction: the buyer sends it'
  for:
  - justification
  - what
- id: hash
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  line: 48
  has: bytes32 hashed = keccak256(abi.encodePacked(msg.sender, min_allocation, max_allocation));
  says: the voucher names the caller and the caller's minimum and maximum allocation
  for:
  - evidence-1
  - what
- id: match
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 50
  - 51
  has: require(recovered_address == claimSigner, "Invalid signer");
  says: the voucher must recover, by ECDSA only, to claimSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 38
  - 69
  has: revert(0x1c, 0x04)
  says: the library reverts when the precompile returns nothing; it forwards all gas and asks no account
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 34
  - 39
  has: claimSigner = _claimSigner;
  says: the constructor sets claimSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nosetter
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 113
  - 133
  has: function setCommitInfo(uint startTs, uint length) onlyOwner external {
  says: the owner functions withdraw ETH, start vesting, and set the token, the sale times and the cap; none writes
    claimSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noupgrade
  selector: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: claimSigner()(address)
  is: '0xe8a16a8eb671f5b53b253d754607b9ab36ced844'
  says: the voucher key at the block
  for:
  - evidence-2
- id: signereoa
  code: '0xe8a16a8eb671f5b53b253d754607b9ab36ced844'
  is: empty
  says: the voucher key's account has no code at the block
  for:
  - what
- id: window
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 42
  - 43
  has: require(block.timestamp < (commit_start + commit_length), "Sale already ended");
  says: commit runs only inside the sale window
  for:
  - what
- id: start0
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: commit_start()(uint256)
  is: '0'
  says: the sale's start time is zero at the block
  for:
  - what
- id: length0
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: commit_length()(uint256)
  is: '0'
  says: the sale's length is zero at the block, so the sale is closed
  for:
  - what
- id: reopen
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 126
  - 129
  has: commit_length = length;
  says: the owner can set a new sale window
  for:
  - action
  - what
- id: owner
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: owner()(address)
  is: '0x185d14066f701f2db39b9bd96372c1a8ca039f29'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0x185d14066f701f2db39b9bd96372c1a8ca039f29'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x185d14066f701f2db39b9bd96372c1a8ca039f29'
  min: 105
  says: the owner's account has sent 105 transactions
  for:
  - what
- id: total
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: total_commited_eth()(uint256)
  is: '17016000000000000000'
  says: buyers have committed 17.016 ETH in all
  for:
  - evidence-3
  - what
- id: cap
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: hard_cap()(uint256)
  is: '500010000000000000000'
  says: the cap is 500.01 ETH, so it is not reached
  for:
  - what
- id: claim
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 81
  - 97
  has: uint totalUserTokens = commited_amount[msg.sender] * 10**18 / PRICE_PER_TOKEN;
  says: claim pays by the recorded commitment and checks no signature
  for:
  - evidence-3
- id: vesting0
  call: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  fn: vesting_start()(uint256)
  is: '0'
  says: vesting has not started at the block, so claim reverts today
  for:
  - evidence-3
- id: withdraw
  source: '0x23278d54f4256599766df648f27a0d576b3de8cd'
  file: src/PresaleManager.sol
  lines:
  - 113
  - 116
  has: '(bool sent,) = owner.call{value: address(this).balance}("");'
  says: the owner can withdraw all the ETH that buyers commit
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23278d54f4256599766df648f27a0d576b3de8cd'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23278d54, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EMBRPresale: presale commitments need a voucher signed by a key set at deployment, and buyers
    submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the sale
    is closed and the owner can reopen it. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: EMBRPresale: presale commitments need a voucher signed by a key set at deployment, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed t"
  claims: "1ee8103b1561c4465f1360e86fab791dd0f34b775fa761ce4be1dfc62d9222ea"
related: []
---

## What happens

This presale takes ETH from buyers who bring a voucher signed by one fixed key. If that key's account takes real code, every voucher fails, and the buyers who send them cannot make the key vouch. The sale is closed at this block; the owner can reopen it.

## Evidence

- [commit](https://etherscan.io/address/0x23278d54f4256599766df648f27a0d576b3de8cd#code) requires the buyer's voucher to recover to claimSigner.
- [The contract](https://etherscan.io/address/0x23278d54f4256599766df648f27a0d576b3de8cd#code) sets claimSigner in its constructor; no function changes it, and there is no upgrade function.
- [claim](https://etherscan.io/address/0x23278d54f4256599766df648f27a0d576b3de8cd#code) checks no signature, so commitments already recorded do not depend on the key. Vesting has not started.

## Reviewer notes

### Mechanism

commit (lines 41-79) is payable and open to any caller. Inside the sale window it hashes (msg.sender, min_allocation, max_allocation), recovers the eth-signed hash with Solady's ECDSA and requires the result to equal claimSigner. claimSigner is written only in the constructor (line 35); the contract is not a proxy. Under EIP-8151, once 0xe8a1...d844 has real code and does not vouch, ecrecover returns nothing, the library reverts with InvalidSignature(), and every commit reverts. The buyer sends the call; only the signer's own code could vouch, and the buyer cannot make it do so. A reverted commit returns the buyer's ETH, so what is lost is access to the presale. An EIP-7702 delegation at the key still recovers. At the block commit_start and commit_length are 0, so commit reverts with 'Sale already ended'. setCommitInfo (lines 126-129) lets the owner, an account without code and with nonce 105, open a new window; 17.016 of 500.01 ETH is committed. claim pays by the recorded amount without a signature, but vesting_start is 0 and ember_token is unset. withdraw sends all ETH to the owner; the ETH balance is 0. Balances of unpriced tokens were not listed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: the window is 0 + 0, but setCommitInfo is onlyOwner, the owner is an account without code (nonce 105) and the cap is not reached, so the path can reopen.
- Ruled out: key-state: claimSigner() returns 0xe8a16a8eb671f5b53b253d754607b9ab36ced844, set and without code at the block; its nonce is 0, which does not show that it is lost.
- Ruled out: direct-path: the contract has no commit without a voucher and no receive function; the owner has no function that records a commitment.
- Ruled out: erc1271: commit and the library's recover have no ERC-1271 or code-size branch.
- Ruled out: gas: the library passes gas() to the precompile, not a constant.
- Ruled out: rechecked-later: the voucher is checked in the call that uses it; claim reads only the recorded amount.
- Ruled out: unused-implementation: not a proxy or clone; this address itself records 17.016 ETH of commitments.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
