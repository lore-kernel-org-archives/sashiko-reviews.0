Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032226;
	b=AiR9pQIB2vmhzjHBgjt2R+n4eWK1t5QhuFKKsLesglb+K/CJs+oM9niTGzDhyKPFWL4Z
	 8jhakuC2mBiV05r+RPEcLfEFWVElD7N8a3nLiwUYtWtqHtRJjPIOzZxxW6GMTMOdLAN1O
	 NG9APZ/xhLIuyWRUnpbZErudViBCpPHQKUz9AaF3YTJNo6rzHs3e0g4PIvheHU+jcBaAj
	 4fnuit0Jwv6UyvK+AMkRhH6KNQiRmsQk1RCYNsbGh88WyM0dMb4Y6jMnfjFHKHNSYVzQZ
	 3rAvr0oX2hW+3lQHdcafley/D51Hzoa471Gx2/ADDBbz2q3gBQzk1Bcbzv++4yzCXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=;
	b=hoC517zrbVsfF6ll7zNjIYEaQkI5GcdwQtB22mLs3TQ0PY3/Ughu6eeU/FsnCGuEw9to
	 xmBZ6mwy1FVInYtup/r+mWBWNvb4RzNooc+rJwzHGCSVwl//t+yO5er4WIF3uDBVMOZnW
	 vCSt02ILy7EDriz7ZBMl/d7Dp36jz8QjTUL/rtR0UPYSk6tMbDojpGehMr8mM93xl+Idm
	 +Mfo+kH5sC7JphiQLynuNfIGi2DxCuNAqXxGyYAyIx4kfsc7wE/dQOum7DoMznmCWCjyt
	 wN8IKVXEsLNfywvI7QZovlZWwgQU2j3AcJeUJuensEyYi5B9YmM3OJdbXQSbjlM0xhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmbQ1YBx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5ZJqi1J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B328606A325
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 09:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B328606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmbQ1YBx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5ZJqi1J
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UmJx2283328
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 09:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=; b=SmbQ1YBxbSXs/2Id
	KXk6UMaNa0ayJoU+l2U13jccX5ER3DOuhd6i0Y8FlP3phxCmdK7jOIvwa9wVQQ59
	0XX6q6u83vihGmylJ1MMUzvARaJFR0xE/zCSbkIw1bOt0XyEHfXamC/BTN23Fc+O
	KRnbnd58nb9PbiOitforHOR1w91xB96JUeMQ63mEu6ZZmAdI2D2B23QtT7Nj5niG
	oSt5vk95gIrtYIFgl8pxWR7Uy5i3GjcQ7r7vAFHO/Gk4xJaRefUBLWte/8TULMVI
	KuOdMV8m3Nf6zNQTZgoJ1EMCSQSZNMqkooqe5cciT6P0RStpNqPoINdLQS3H7PVY
	XCGVLA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrbtk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 09:50:25 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so1017606eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 01:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032225; x=1796637025; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=;
        b=P5ZJqi1J1TtdScxD3BQ1N60G9obTA/EX+Ja0uT4P+PEHLmxeCQ7reGUSJ9dltNnwsK
         nhSEsWpqYLzek9zOFn+eqnTE3t3Q7uIFlgKfdcCIx19ZKxUXyovOnEku0h3eLBbrQwbv
         Klt5vngGrIg10/g1GNF0+XVugnp3aIPAFNOCe3WfXrAh/L9owra3yIfMEuv8T5DxU8Ho
         7zHDl8jCCLJSZEc4RRAe/I4D1cSNHrQrGOCfFtj2INPEn5og0ZCQ2PYhyaV717Y9BhAG
         1vCy9Z3JQ5ezh3qao74WMRgWM97SaArwiJoIRT1IrfGoZSX9w23+1QJ+94NQz7vbimUC
         gY2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032225; x=1796637025;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=;
        b=aE1kF+6wa/c0OUpSOp3dc2kVk34ldAow1bfTbpXvTLmS2f11BWsurD2UNr5N/qaAjZ
         SqCYYBPnq/EqWhdWRiMCHuX2DmxPV8w/+cgVZbacS10Qz9/aWr5AVInqNN/a3t0yISf0
         VmrF9M/Nv7acSW92ZAQiNQElsi4fknJXYusJ2F+N/8WrerM4i/5mqSghE7LAlsQvzn4n
         InfVAUelZdpTBVBwomd5NjB1t4TA2hh/1HY04ypd3wTGooRDENu9L8VZ1piQu/UkWA6e
         n/iOdhezXNdTbyb47DZylYeDb3NxV22cWxjyjs1kE4xwEnKEAH8dxRsemKQ9KjL9PqZp
         n/Ig==
X-Gm-Message-State: APuU4Z+boXoQC209sx4m1r+1nNxO9JqYUYoSdRdY4KXCaUmIzkYNQ8IU
	3eDhKVnAy32utTUOhaMNj5x4FKSryoLrkrrf7UNplG36hrh68/ApepcRG9pNA9mg+5b2IVuejew
	wbRZZjRIceTfi3S09PICpcjRe4Y/+GrzNVW5DXvH6aNdk4ai6ui+i4HXTJTjIVWgR1B3Fuzdf/1
	cuCA4=
X-Gm-Gg: AZFdTZdyMDlIatntBJ8mjrxV77IsERX1CoYkEb8meaD3jWq1R1ycYLnt8vy6BUvkt/1
	r+3wURCp3XpbrZBhJv5lUJplBU2HoiYYn4nDj+xwukHL9W5nbHEtdP1NCwqrEc7mJXorW9mmnpv
	U63qOe/VpfTJ5lQjbSD9NqXULHrXDJfsvhq0GuXA/yfUSTzx94grPS17e8ti8G1NIn68nFaneOr
	nca1ne9U61luzBMj6/wLw6QB6aYoPhcO8r8YcQKjNskm/xYKrEYrb/1WVI5g0sNXSgvDnypVrA1
	O1oe6QfS4Sc42tI/j6wqM3HX2I2fDoajoC6uen6aSyw9irtqlo030FtPynCqMUu4UuUbxBeYYSM
	ETn+y0KlOgqMuWpqQGkkSGYOiu0725oJXy2twUloVOh/x1hoUBZ2TSU1O/BCeDgLz4X/5kPj5qx
	Q=
X-Received: by 2002:a05:7300:108:b0:375:50d9:474e with SMTP id 5a478bee46e88-3856c0d0bb4mr41137659eec.4.1796032224839;
        Mon, 30 Nov 2026 01:50:24 -0800 (PST)
X-Received: by 2002:a05:7300:108:b0:375:50d9:474e with SMTP id 5a478bee46e88-3856c0d0bb4mr41137626eec.4.1796032224200;
        Mon, 30 Nov 2026 01:50:24 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm14178462eec.22.2026.11.30.01.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:50:23 -0800 (PST)
Date: Mon, 30 Nov 2026 15:20:18 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v19 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI
 to HDMI driver
Message-ID: <aw1G2oewMGI1LULy@hu-mdsor-hyd.qualcomm.com>
References: <20261123-lt9611c-v7-v19-0-1fbe2b7b5211@oss.qualcomm.com>
 <20261123-lt9611c-v7-v19-2-1fbe2b7b5211@oss.qualcomm.com>
 <sashiko-outbox-228772@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-228772@kernel.org>
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d46e1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=Kz8-B0t5AAAA:8
 a=hGUCUOqC1-pgpJALGjwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-GUID: jh4EHqvgK2aib-9wUlltN5Txf7cX-egv
X-Proofpoint-ORIG-GUID: jh4EHqvgK2aib-9wUlltN5Txf7cX-egv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXz07ttWUnd7Lr
 cdkRqOs3qy5emJ85Vjs6Rg2dYgglNj59cldqqtQsI5t+symJRnjDGF8Mp8aY2fYzmziEDctqPyS
 /X5nn9biQtY1nW1T4+7ly8vmobKK9Co=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzoTHqpUA80lf
 2R8z1pCfkSjMxpkfPcJfayNmCfHf1tZ86vfcmtMM3sNenJWvQcIBrZcyAdFhcOyHYwl7yMfFLVZ
 DPPh57N6tI+X5EvhKtwA/AeplC9tq9OKeiTcXvhHJEtrbpjWJO5gTkFX0GI20EK1oQJSimHP7KJ
 oxgVnZ65BFT4i8vjZgSI1mKW5V4Jn+yq8H8611LEX6wHVRB6wG1dyOiL8XAegSycGD1OPK8gIjJ
 4fJrKpTmEsndJU4EGy7jp593ow1A1BCH2pQleystY7Kw/tpIX+cbtEUB9QqF9aKFnUSghJYnZY9
 Go3MONtl1qn2o851BlkXIkI13l51wrZqkCc3uzXBilY0wx3ZE4+BRhhqvKtlNdL45SxnHZIfcdU
 /dvwgymTXvNc/f61bCXQ8hWx8l2zHUTPgek4SxIQhwD7tcrbzATQLuc4uC1Jk7j1DOod7H25qlB
 5PycL6IyWoh2HZunEkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1011 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On Mon, Nov 23, 2026 at 06:38:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] drm/bridge: missing bridge.supported_hdmi_ver init in
>   lt9611c_probe()
The supported_hdmi_ver field is introduced by cc6d8b2f87b9 ("drm/display: bridge_connector: Convert to drmm_connector_hdmi_init()") which is currently in drm-misc-next but not yet in a stable base that this series can depend on. Once that commit lands in a mutually agreed base tree, we'll add the supported_hdmi_ver initialization in a follow-up.
> - [Medium] drm/bridge: missing empty-firmware check in
>   lt9611c_firmware_upgrade()
Will be solved in v20
> - [Medium] drm/bridge: lt9611c: unlinked PM suspend/resume loses bridge
>   and HPD state
Will be solved in v20
> - [Low] drm/bridge: unlocked reset recovery in lt9611c_bridge_suspend()
Will be fixed in v20
> - [Low] drm/bridge: u8 packet index overflow in lt9611c_get_edid_block()
Will be fixed in v20
> - [Low] drm/bridge: missing static qualifier on lt9611c_bridge_pm_ops
Will be fixed in v20
> - [Low] drm/bridge: dev_err_probe() used in runtime sysfs firmware
>   upgrade path
Will be fixed in v20
> - [Low] drm/bridge: unused write-only hdmi_connected field in struct
>   lt9611c
Will be fixed in v20
> --
> 
> commit e4dc76d7da66404497a0938b0ca6f5f1ea01fe2d
> Author: Sunyun Yang <syyang@lontium.com>
> 
> drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> This commit adds a DRM bridge driver for the Lontium LT9611C, LT9611EX,
> and LT9611UXD MIPI DSI to HDMI bridge chips, supporting EDID reading, HPD
> handling, I2S HDMI audio, dual-DSI mode, and sysfs firmware upgrades.
> 
> > diff --git a/drivers/gpu/drm/bridge/lontium-lt9611c.c b/drivers/gpu/drm/bridge/lontium-lt9611c.c
> > new file mode 100644
> > index 0000000000000..e7c579cd80d5a
> > --- /dev/null
> > +++ b/drivers/gpu/drm/bridge/lontium-lt9611c.c
> > @@ -0,0 +1,1406 @@
> 
> [ ... ]
> 
> > +struct lt9611c {
> > +	struct device *dev;
> > +	struct i2c_client *client;
> > +	struct drm_bridge bridge;
> > +	struct regmap *regmap;
> > +	struct mutex mcu_lock;
> > +	struct work_struct work;
> > +	struct gpio_desc *reset_gpio;
> > +	struct regulator_bulk_data supplies[2];
> > +	int fw_version;
> > +	const struct lt9611c_chip_data *cdata;
> > +	bool hdmi_connected;
> > +	bool dual_dsi;
> > +};
> 
> [Severity: Low]
> This isn't a bug, but hdmi_connected is only ever written in
> lt9611c_detect_hpd() and never read.
> 
> [ ... ]
> 
> > +static int lt9611c_upgrade_result(struct lt9611c *lt9611c, u8 fw_crc)
> > +{
> > +	struct device *dev = lt9611c->dev;
> > +	unsigned int crc_result;
> > +	int ret;
> > +
> > +	regmap_write(lt9611c->regmap, LT9611C_MCU_HALT, LT9611C_MCU_HALT_ENABLE);
> > +	ret = regmap_read(lt9611c->regmap, LT9611C_FLASH_CRC, &crc_result);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to read firmware crc\n");
> > +
> > +	if (crc_result != fw_crc) {
> > +		dev_err(dev, "lt9611c fw upgrade failed, expected crc=0x%02x, read crc=0x%02x\n",
> > +			fw_crc, crc_result);
> > +		return -EIO;
> > +	}
> > +
> > +	dev_info(dev, "lt9611c firmware upgrade success, crc=0x%02x\n", crc_result);
> > +	return 0;
> > +}
> > +
> > +static int lt9611c_firmware_upgrade(struct lt9611c *lt9611c)
> > +{
> > +	struct device *dev = lt9611c->dev;
> > +	const struct firmware *fw;
> > +	const size_t total_size = FW_SIZE - 1;
> > +	u8 fw_crc;
> > +	int ret;
> > +
> > +	ret = request_firmware(&fw, FW_FILE, dev);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to load '%s'\n", FW_FILE);
> 
> [Severity: Low]
> Should lt9611c_firmware_upgrade() and lt9611c_upgrade_result() use
> dev_err() instead of dev_err_probe()?  Both functions are also called at
> runtime from the sysfs firmware_store() handler.
> 
> > +	if (fw->size > total_size) {
> > +		dev_err(dev, "firmware too large (%zu > %zu)\n", fw->size, total_size);
> > +		ret = -EINVAL;
> > +		goto out_release_fw;
> > +	}
> 
> [Severity: Medium]
> What happens if request_firmware() loads an empty (0-byte) firmware file?
> 
> Because fw->size == 0 is not rejected here, lt9611c_block_erase() erases
> both flash blocks to 0xff, lt9611c_write_data() computes npages = 0 and
> writes nothing, and lt9611c_write_crc() programs the CRC of 65535 bytes of
> 0xff at 0xffff.  lt9611c_upgrade_result() then sees a matching CRC and
> reports a successful upgrade with the SPI flash completely erased.
> 
> [ ... ]
> 
> > +static int lt9611c_get_edid_block(void *data, u8 *buf,
> > +				  unsigned int block, size_t len)
> > +{
> > +	struct lt9611c *lt9611c = data;
> > +	struct device *dev = lt9611c->dev;
> > +	u8 edid_raw[LT9611C_CMD_Y0_SIZE + LT9611C_EDID_BUF_SIZE];
> > +	u8 y0;
> > +	int ret, i, offset = 0;
> > +	struct lt9611c_cmd cmd = {
> > +		.hdr = { LT9611C_FUNC_READ, LT9611C_TYPE_HDMI, 0x33, LT9611C_CMD_SEP },
> > +	};
> > +	struct lt9611c_rsp rsp = {
> > +		.data = edid_raw,
> > +		.data_len = LT9611C_CMD_Y0_SIZE + LT9611C_EDID_BUF_SIZE,
> > +	};
> > +
> > +	if (len != 128)
> > +		return -EINVAL;
> > +	guard(mutex)(&lt9611c->mcu_lock);
> > +
> > +	for (i = 0; i < 4; i++) {
> > +		y0 = block * 4 + i;
> > +		cmd.data = &y0;
> > +		cmd.data_len = 1;
> > +		ret = lt9611c_read_write_flow(lt9611c, &cmd, &rsp);
> 
> [Severity: Low]
> Can y0 overflow when block >= 64?  An EDID can have up to 256 blocks, so
> block * 4 + i wraps around in u8 and reads packet (block % 64) * 4 + i
> instead of returning -EINVAL.
> 
> [ ... ]
> 
> > +	lt9611c->bridge.of_node = client->dev.of_node;
> > +	lt9611c->bridge.ops = DRM_BRIDGE_OP_DETECT |
> > +			DRM_BRIDGE_OP_EDID |
> > +			DRM_BRIDGE_OP_HPD |
> > +			DRM_BRIDGE_OP_HDMI |
> > +			DRM_BRIDGE_OP_HDMI_AUDIO;
> > +	lt9611c->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
> > +
> > +	lt9611c->bridge.vendor = "Lontium";
> > +	lt9611c->bridge.product = "LT9611C";
> > +
> > +	lt9611c->bridge.hdmi_audio_dev = dev;
> > +	lt9611c->bridge.hdmi_audio_max_i2s_playback_channels = 8;
> > +	lt9611c->bridge.hdmi_audio_dai_port = 2;
> > +
> > +	drm_bridge_add(&lt9611c->bridge);
> 
> [Severity: Medium]
> Should lt9611c_probe() initialize lt9611c->bridge.supported_hdmi_ver before
> calling drm_bridge_add()?
> 
> Because DRM_BRIDGE_OP_HDMI is set while supported_hdmi_ver is left at
> HDMI_VERSION_UNKNOWN, drm_bridge_add() triggers DRM_WARN("HDMI bridge
> misses supported HDMI version\n") on every probe, and
> drmm_connector_hdmi_init() leaves connector->hdmi.max_tmds_char_rate at 0
> and skips the HDMI 2.0 scrambler callback check for CHIP_LT9611UXD.
> 
> [ ... ]
> 
> > +static int lt9611c_bridge_suspend(struct device *dev)
> > +{
> > +	struct lt9611c *lt9611c = dev_get_drvdata(dev);
> > +	int ret;
> > +
> > +	disable_irq(lt9611c->client->irq);
> > +	cancel_work_sync(&lt9611c->work);
> > +
> > +	mutex_lock(&lt9611c->mcu_lock);
> > +	gpiod_set_value_cansleep(lt9611c->reset_gpio, 1);
> > +	ret = regulator_bulk_disable(ARRAY_SIZE(lt9611c->supplies), lt9611c->supplies);
> > +	mutex_unlock(&lt9611c->mcu_lock);
> > +
> > +	if (ret) {
> > +		dev_err(lt9611c->dev, "regulator bulk disable failed\n");
> > +		gpiod_set_value_cansleep(lt9611c->reset_gpio, 0);
> > +		msleep(400);
> > +		enable_irq(lt9611c->client->irq);
> > +		return ret;
> > +	}
> 
> [Severity: Low]
> If regulator_bulk_disable() fails here, does dropping mcu_lock before
> deasserting reset_gpio and waiting 400 ms allow concurrent mcu_lock holders
> to talk to the MCU while it is still held in reset or booting?
> 
> > +
> > +	return 0;
> > +}
> > +
> > +static int lt9611c_bridge_resume(struct device *dev)
> > +{
> > +	struct lt9611c *lt9611c = dev_get_drvdata(dev);
> > +	int ret;
> > +
> > +	ret = regulator_bulk_enable(ARRAY_SIZE(lt9611c->supplies), lt9611c->supplies);
> > +	if (ret) {
> > +		dev_err(lt9611c->dev, "regulator bulk enable failed\n");
> > +		return ret;
> > +	}
> > +
> > +	mutex_lock(&lt9611c->mcu_lock);
> > +	lt9611c_reset(lt9611c);
> > +	mutex_unlock(&lt9611c->mcu_lock);
> > +
> > +	enable_irq(lt9611c->client->irq);
> > +	return 0;
> > +}
> 
> [Severity: Medium]
> As reported by Dmitry Baryshkov on v7 [1], can system suspend and resume
> miss hotplug events or lose the programmed bridge state?
> 
> During suspend and resume, the falling-edge client->irq is disabled across
> power-off and the 400 ms lt9611c_reset() delay, and drm_bridge_hpd_disable()
> clears bridge->hpd_cb until drm_kms_helper_poll_enable() runs, so cable
> changes while powered off are never reported unless HPD status is re-read
> after resume.  In addition, because cyclic OF graph links between the DSI
> host and lt9611c are relaxed to DL_FLAG_SYNC_STATE_ONLY and no device link
> orders lt9611c before the DRM device on dpm_list, DRM drivers that call
> drm_mode_config_helper_resume() from their .resume callback can run
> lt9611c_bridge_atomic_enable() while lt9611c is still powered down, after
> which lt9611c_bridge_resume() resets the chip and wipes the video timing,
> dual-DSI, and infoframe state.
> 
> > +
> > +DEFINE_SIMPLE_DEV_PM_OPS(lt9611c_bridge_pm_ops,
> > +			 lt9611c_bridge_suspend, lt9611c_bridge_resume);
> 
> [Severity: Low]
> Should DEFINE_SIMPLE_DEV_PM_OPS() be prefixed with static so
> lt9611c_bridge_pm_ops is not exported with external linkage?
> 
> [1] https://lore.kernel.org/r/4t3bar2svwex4wojumql2t66ivtj6bsxnt7pgmygnc7og4zquh@fs7wdd4k4cjp
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261123-lt9611c-v7-v19-0-1fbe2b7b5211@oss.qualcomm.com?part=2
