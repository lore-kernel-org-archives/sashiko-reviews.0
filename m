Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419665;
	b=Uj5mV3LzklQZ/AmPdqnHyh6okJM//pEgg0LrQphted9e2KfaoSaWBI+yevIZTV9WHthb
	 yzN9MRK1APJ3i4edj4v9atsnQsTZCKclaXS67xCFMYGFj1GacgASvlQYl07Pw+HPH4LjY
	 1MXufU8+EpQxuJISvfjC40bfd/EM+zmhj78MOJ2iZS8ZTbbpjLOK3gmrb0mGSnbzyHLNo
	 coVrWZ8GOAKiHku8OulPB22JePxy2lABZ4Z8X6pGFh9F5elrQsDezPkDtfPO+N9QPgil9
	 /M1YCiv03yWwRDjKryd5HlOfkLXEskNzUvglHhxGQ9CGiHia1voaZeGLqWNvsnoP7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419665;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=q8hHJWP5LUE+9XytqrxJVlkmcnbFq/hU6NoQnruQWG8=;
	b=KIdR+CG8oMSgAV4yT+UB7WKwBwNQ5egp61WaLWmiSv3/D+2nbzvXQis2nZWp4BxmkoEn
	 CkQTxDl3Xm7yvTLZ2+33qF1VT/cpGy4fxf84aIN0WcN/Q8WAAeRn2IyM3PFj954xCY5L6
	 crFA5AX9L650XCTF1mG63s49cS9WSq2k/pn/uDyCothxbfrjhsQT4nbLawTsbNcvEH5jN
	 bIEeiJoRZNk6n6GbZarkyoYUEvEdAtg9AMBn0ABMY0viTDxXENela2nDIXWHMXGjYGZnd
	 nJALarlXCjXR51uQlLgQz7YdqEtjqsuAk9Q7FFSmF6Go0IcRqLKVl6aJjgqi06FKpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0222606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0222606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0641108-0.000121976-0.935767;FP=771057517983712370|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPEeuyO_1797419650;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPEeuyO_1797419650 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 19:14:12 +0800
Message-ID: <e16beebb-315e-4df6-904b-1e8923c6b35c@motor-comm.com>
Date: Wed, 16 Dec 2026 19:14:09 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v30 3/3] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
To: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
References: <20261214104254.2019202-1-kyle.switch@motor-comm.com>
 <20261214104254.2019202-4-kyle.switch@motor-comm.com>
 <sashiko-outbox-270406@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-270406@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/15/26 18:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [High] net: phy: motorcomm: yt8824_probe() returns 1 on sibling ports,
>    failing probe
> - [Medium] net: phy: motorcomm: yt8824_utp_shared_group() hardcodes
>    10g-qxgmii base 0
> - [Medium] net: phy: motorcomm: missing WA in
>    yt8824_config_utp_init_paged()
> - [Medium] net: phy: motorcomm: per-UTP register 0x3d0 skipped on second
>    port of pair
> - [Medium] net: phy: motorcomm: stale pause flags in
>    yt8824_read_status_paged()
> - [Medium] net: phy: motorcomm: bad unwind in
>    yt8824_power_on()/yt8824_power_down()
> - [Medium] net: phy: motorcomm: mdio_lock held across sleep polling in
>    YT8824 reset
> - [Low] net: phy: motorcomm: wrong kernel-doc name above
>    yt8824_soft_reset()
> - [Low] net: phy: motorcomm: duplicated PMA/SerDes wrapper in YT8824
>    reset/power paths
> --
>
> commit 4126933a592f78c84b1404bc31e28877bd1c21ee
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: phy: Add driver for Motorcomm Quad 2.5GbE phy
>
> This commit adds support for the Motorcomm YT8824 quad-port 2.5G PHY to the
> motorcomm driver using the phy_package helpers for shared register spaces.
>
>> diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
>> index 958ea615678cd..10b289d299bd5 100644
>> --- a/drivers/net/phy/motorcomm.c
>> +++ b/drivers/net/phy/motorcomm.c
> [ ... ]
>
>> @@ -3659,126 +3998,1942 @@ static int yt8821_resume(struct phy_device *phydev)
> [ ... ]
>
>> +static int yt8824_sds_isolate_and_softreset_paged(struct phy_device *phydev)
>> +{
>> +	int old_page = YT8824_RSSR_UTP_SPACE;
>> +	int val = 0;
>> +	int ret = -1;
>> +
>> +	old_page = phy_select_page(phydev, YT8824_RSSR_SERDES_SPACE);
>> +	if (old_page < 0)
>> +		goto err_restore_page;
>> +
>> +	/* sds softreset and disable isolate */
>> +	ret = __phy_modify(phydev, MII_BMCR, BMCR_RESET | BMCR_ISOLATE,
>> +			   BMCR_RESET & ~BMCR_ISOLATE);
>> +	if (ret < 0)
>> +		goto err_restore_page;
>> +
>> +	/* For operations on the SerDes address space, the lock must be held
>> +	 * throughout the entire process to prevent other PHY operations from
>> +	 * mistakenly switching the address space to UTP, since the four PHYs
>> +	 * share the bit that switches the address space.
>> +	 */
>> +	ret = read_poll_timeout(__phy_read, val,
>> +				(val < 0) || !(val & BMCR_RESET), 50000, 600000,
>> +				true, phydev, MII_BMCR);
> [Severity: Medium]
> Does holding phydev->mdio.bus->mdio_lock across read_poll_timeout() stall
> every unrelated device on the MDIO bus during SerDes soft reset?
>
> Because sleep_before_read is true with a 50 ms interval and 600 ms timeout,
> mdio_lock stays held for at least 12.5 ms on every reset (and up to 1.2 s if
> a timeout triggers the retry path via yt8824_restore_working_status()).  The
> same pattern is used in yt8824_extern_sds_softreset(), so each 10g-qxgmii
> port holds mdio_lock across sleep polling three times during phy_init_hw().
>
> Since priv->shared_lock already serializes sibling YT8824 ports, the SerDes
> MII_BMCR write can use phy_modify_paged() and the reset poll can use
> read_poll_timeout() with phy_read_paged() so mdio_lock is released between
> sleeps.
>
> [ ... ]
>
>> +/**
>> + * yt8521_write_page() - write reg page
>> + * @phydev: a pointer to a &struct phy_device
>> + *
>> + * Returns: 0 or negative errno code
>> + */
>> +static int yt8824_soft_reset(struct phy_device *phydev)
> [Severity: Low]
> The kernel-doc comment above yt8824_soft_reset() names yt8521_write_page(),
> which triggers a W=1 scripts/kernel-doc prototype mismatch warning.  The
> kernel-doc headers for yt8824_utp_power_on() and yt8824_utp_power_down()
> also use a colon instead of a hyphen before the short description.
>
> [ ... ]
will fix in next patch.
>> +	mutex_lock(&priv->shared_lock);
>> +	if (priv->package_mode == PHY_INTERFACE_MODE_INTERNAL) {
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_1);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_utp_softreset_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_NORMAL);
>> +		if (ret < 0)
>> +			goto retry;
>> +	} else {
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_1);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_sds_isolate_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_utp_softreset_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_NORMAL);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_sds_isolate_and_softreset_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +	}
> [Severity: Low]
> This isn't a bug, but yt8824_soft_reset(), yt8824_power_on(), and
> yt8824_power_down() each duplicate the same internal/external PMA testmode
> and SerDes isolation sequence, differing only in the UTP operation and
> rollback.  Guarding only the two SerDes calls with package_mode !=
> PHY_INTERFACE_MODE_INTERNAL in a single shared helper would remove over a
> hundred lines of duplicated control flow.
>
> [ ... ]
>
>> +static int yt8824_utp_shared_group(struct yt8824_shared_priv *priv, int addr)
>> +{
>> +	int base;
>> +
>> +	if (priv->package_mode == PHY_INTERFACE_MODE_INTERNAL)
>> +		base = 4;
>> +	else
>> +		base = 0;
>> +
>> +	if (addr < base || addr >= base + YT8824_UTP_SHARED_GROUPS * 2)
>> +		return -EINVAL;
>> +
>> +	return (addr - base) / 2;
>> +}
> [Severity: Medium]
> Can yt8824_utp_shared_group() fail with -EINVAL for 10g-qxgmii packages
> strapped to a non-zero base MDIO address?
>
> Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml allows package
> reg values from 4 to 31 (base + 4) in 10g-qxgmii mode, which
> of_phy_package_join() stores in phydev->shared->base_addr.  Hardcoding base
> to 0 rejects any member PHY at MDIO address 4 or higher and breaks
> yt8824_config_init() on all four ports; deriving base from
> phydev->shared->base_addr - 4 would support non-zero strapping.
>
> [ ... ]
>
This will be optimized to identify the first two ports and the last two 
ports of the PHY 8824.
>> +	if (priv->utp_shared_initialized[grp])
>> +		return 0;
>> +
>> +	ret = phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	/* idle err detect enable */
>> +	ctrl = YT8824_IDLE_DETECT;
>> +	mask = YT8824_IDLE_DETECT;
>> +	ret = ytphy_modify_ext_with_lock(phydev,
>> +					 YT8824_IDLE_CTRL_REG,
>> +					 mask, ctrl);
> [Severity: Medium]
> Is YT8824_IDLE_CTRL_REG (0x3d0) skipped on the second port of every UTP
> pair?
>
> Register 0x3d0 is in the 0x0..0x9fff per-UTP private extended space rather
> than the 0xa000+ pair-shared top extended space, so the early return on
> priv->utp_shared_initialized[grp] leaves YT8824_IDLE_DETECT unconfigured on
> half the ports.  It is also written after yt8824_config_utp_init_paged()
> has cleared BMCR_PDOWN and reset the UTP; moving this write into
> yt8824_config_utp_init_paged() avoids both issues.
>
> [ ... ]
>
will fixed in next patch.
>> +	/*
>> +	 * No SerDes isolate workaround here: this runs only from
>> +	 * yt8824_config_init(), before the shared lane is active, and
>> +	 * yt8824_soft_reset() at the end of config_init applies the full
>> +	 * isolate/softreset sequence. Do not call this outside the
>> +	 * config_init path without adding the workaround.
>> +	 */
>> +	ret = phy_modify(phydev, MII_BMCR, BMCR_PDOWN, BMCR_PDOWN);
> [Severity: Medium]
> Can yt8824_config_utp_init_paged() toggle BMCR_PDOWN and BMCR_RESET while
> sibling ports are already active on the shared 10g-qxgmii SerDes lane?
>
> In phylib, phy_attach_direct() and phy_mii_ioctl() invoke phy_init_hw() ->
> yt8824_config_init() independently per port, so port 0 can already be live
> when port 1..3 initializes or resets.  Both the BMCR_PDOWN write here (which
> also omits MDIO_PMA_10GBT_TESTMODE_1) and the BMCR_PDOWN clear and
> BMCR_RESET at the end of yt8824_config_utp_init_paged() bypass the SerDes
> isolation workaround enforced by yt8824_soft_reset(), yt8824_power_on(), and
> yt8824_power_down().
>
> [ ... ]
It won't affect other ports, as they operate on independent MII register 
spaces.
>> +	if (phydev->autoneg == AUTONEG_ENABLE && phydev->autoneg_complete) {
>> +		ret = genphy_c45_read_lpa(phydev);
>> +		if (ret < 0)
>> +			return ret;
>> +	}
>> +
>> +	if (!phydev->link) {
>> +		if (phydev->autoneg == AUTONEG_ENABLE) {
>> +			phydev->speed = SPEED_UNKNOWN;
>> +			phydev->duplex = DUPLEX_UNKNOWN;
>> +			phy_resolve_aneg_pause(phydev);
>> +		}
>> +		return 0;
>> +	}
>> +
>> +	ret = phy_read(phydev, YTPHY_SPECIFIC_STATUS_REG);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	val = ret;
>> +
>> +	yt8821_adjust_status(phydev, val);
>> +
>> +	if (phydev->autoneg == AUTONEG_ENABLE)
>> +		phy_resolve_aneg_pause(phydev);
> [Severity: Medium]
> Can phydev->pause and phydev->asym_pause remain stale as true on half-duplex
> or down links?
>
> genphy_c45_read_lpa() unconditionally assigns phydev->pause and
> phydev->asym_pause from MDIO_AN_LPA without checking link or duplex, and
> phy_resolve_aneg_pause() only updates them when phydev->duplex ==
> DUPLEX_FULL.  When a partner advertises pause on a 10/100M half-duplex link
> (or when link drops with autoneg_complete set), phy_pause_str() and MAC
> adjust_link callbacks see stale pause flags; clearing phydev->pause and
> phydev->asym_pause to false before phy_resolve_aneg_pause() prevents this.
>
> [ ... ]
okay, will update this in next patch.
>> +	} else {
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_1);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_sds_isolate_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_utp_power_on(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_NORMAL);
>> +		if (ret < 0)
>> +			goto retry;
>> +
>> +		ret = yt8824_sds_isolate_and_softreset_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +	}
>> +	return 0;
>> +
>> +retry:
>> +	/*
>> +	 * If the PHY up operation succeeds but the subsequent operation
>> +	 * fails, revert to the default state.
>> +	 */
>> +	r = yt8824_utp_power_down(phydev);
>> +	if (ret >= 0 && r < 0)
>> +		ret = r;
>> +	ret = yt8824_restore_working_status(phydev, ret);
>> +	return ret;
>> +}
> [Severity: Medium]
> Does the shared retry path in yt8824_power_on() violate the BMCR_PDOWN
> workaround when an earlier or later step fails?
>
> If setting MDIO_PMA_10GBT_TESTMODE_1 or yt8824_sds_isolate_paged() fails,
> or if yt8824_sds_isolate_and_softreset_paged() fails after TESTMODE_NORMAL
> has already been restored, jumping to retry calls yt8824_utp_power_down()
> outside TESTMODE_1 or SerDes isolation and then issues a SerDes soft reset
> even when the channel was never isolated.  yt8824_power_down() has the same
> unwind problem in reverse.
>
> [ ... ]
okay, will use yt8824_power_down() instead of yt8824_utp_power_down().
>> +	phy_package_lock(phydev);
>> +	if (phy_package_probe_once(phydev)) {
>> +		/*
>> +		 * First port to probe: run DT validation exactly once and
>> +		 * record the outcome under the package lock, so siblings can
>> +		 * observe it before the lock is dropped.
>> +		 */
>> +		ret = yt8824_phy_package_probe_once(phydev);
>> +		shared_priv->package_validated = ret ? ret : 1;
>> +	} else {
>> +		/*
>> +		 * Another port has already consumed the once bit and recorded
>> +		 * its validation result under the package lock. Reuse it
>> +		 * verbatim: a recorded failure is permanent until the whole
>> +		 * shared package is torn down and re-allocated, so there is no
>> +		 * per-port retry here.
>> +		 */
>> +		ret = shared_priv->package_validated;
>> +	}
>> +	phy_package_unlock(phydev);
>> +
>> +	return ret;
>> +}
> [Severity: High]
> Does yt8824_probe() return 1 on sibling ports and fail their probe?
>
> After the first port validates the DT and stores 1 in
> shared_priv->package_validated, ports 1..3 take the else branch and return
> 1.  phy_probe() treats any non-zero return as an error, re-asserts reset,
> and leaves ports 1..3 unbound; normalizing positive package_validated back
> to 0 avoids this.
okay,will fix this in next patch.
