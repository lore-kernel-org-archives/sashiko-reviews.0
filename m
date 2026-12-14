Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258005;
	b=mLK9vN53FwV86DHNqjdXsmOuAgby810kbDLSSJkYTei+mPic1V7lz7K+lesjSh+p19h1
	 amOg5m+YTSvVs2GTIBrqJh4j4pZgcril9axYvkVSYy5xYKfkB2g20Yq7P8blHA2mibBRn
	 SLp8/xk6ZuF6YoY8ueW/se3hQmaC0sNzD7nn8HArpL3/uaU+ejXwph0DzRnoY/mIi5u7f
	 H+4vmyM4ZKgtdBXHWVWO1Zbo7V0XCGGnr45osPbNSNjdggGjIoaqKHVMpLJKXfb1NjQCs
	 LrN7fkwbGjPdla/x0KY8C0pZKtDnHxQtUtYGkbVQ+RVyPsd5YeyjQTokTbCHJgvTgQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258005;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/jkwtaStF0CZKwMcNWXC7oMKS1MH+kZk+sOHguhEc6Y=;
	b=SMxucfooGix0jUG+7ofQume4746Bv+OefuItWI7tdnqhChRExZXA2omvoZFicNoK50BZ
	 qPr46mHv2MhN7s90qaBiIcc4Jzy2xTXIQ81MSmo7vW4gZtZ9xwWD04nvwI6OkVlIlAVCJ
	 F2SguOrY42wMKxCZwu77EcGGWPUYsEycnaoEivVedAV3exOE5FDiB8XDvihUlDJJe1O1V
	 CY2U+hsTs74xocQuujDA+cJAP72FpMCl0YgbXsmv2m/x5STppy3C4kkjCJ/VYwJtX4CTf
	 Jm1BgehfRZae2LUCZDdlcbB7dJc2bKaumYQ1vpKdiQuOc1g5+xjizpCTOOQwXbPATng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLsYTdp+;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6FC606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLsYTdp+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258005; x=1828794005;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/jkwtaStF0CZKwMcNWXC7oMKS1MH+kZk+sOHguhEc6Y=;
  b=WLsYTdp+ime+gW/Dq8t7ErRDx42erUq0MZ6VQqEFD/NtCnuBhN92nIGX
   znBj05FfQLL8yKR6SQhcrTQohhyZ2Y4hVCKB2qsY3LE1efkdf4OSbxyQT
   693iyXraYzKtZmG91rpgvCmEU6mhMN5SiG19GcsBbfrqAS36EVur0qqZJ
   i8Sn0TtZuzF9bqT4LM7uuJWRgyCUOO/BluqQdZ9lDd8OfieK5yXNxjDh9
   uozZlEWEpl2o64UTKWJbHd9lksGhfABiNvl98qgCS5pjtbP5G2lmnr2TZ
   FG8TGzQsKaRKyX/XfaYt2D8wtGIgXQhxGedT7hAkp50bw59YboE7Vedey
   A==;
X-CSE-ConnectionGUID: 7Q4TZYFMSq6WMwP9P/1y2g==
X-CSE-MsgGUID: Q+qD/FDcSk2HNIjpSTzkHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6263685"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6263685"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:04 -0800
X-CSE-ConnectionGUID: wg9yevBiRjyKnmuL/SCtgw==
X-CSE-MsgGUID: Z0Wp882qSV6THQNgd+ArRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18382383"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:05 -0800
Received: from [10.246.17.17] (unknown [10.246.17.17])
	by linux.intel.com (Postfix) with ESMTP id 0D6E320B8CD1;
	Mon, 14 Dec 2026 06:20:02 -0800 (PST)
Message-ID: <018e315f-18e7-4bb6-a3fe-831fdac61fb5@linux.intel.com>
Date: Mon, 14 Dec 2026 15:20:01 +0100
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
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
To: sashiko-reviews@lists.linux.dev
Cc: linux-i3c@lists.infradead.org, Frank.Li@kernel.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
 <sashiko-outbox-263335@kernel.org>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <sashiko-outbox-263335@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/2026 1:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] i3c: world-readable status sysfs attr allows unprivileged
>    GETSTATUS I/O
> - [Medium] i3c: i3c_dev_getstatus_locked() omits master->shutting_down
>    check
> --
> 
> commit 335cc6786d0700da841b02254ea30837fcc1a5de
> Author: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
> 
> i3c: master: Expose GETSTATUS CCC via sysfs
> 
> This commit adds a read-only "status" sysfs attribute to I3C target devices
> that issues a GETSTATUS CCC and returns the 16-bit Device Status, along with
> its ABI documentation.
> 
>> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
>> index ec171c41f7f31..6ddbeadd03840 100644
>> --- a/drivers/i3c/master.c
>> +++ b/drivers/i3c/master.c
>> @@ -304,6 +304,21 @@ static ssize_t modalias_show(struct device *dev,
>>   }
>>   static DEVICE_ATTR_RO(modalias);
>>   
>> +static ssize_t status_show(struct device *dev,
>> +			   struct device_attribute *da,
>> +			   char *buf)
>> +{
>> +	u16 status;
>> +	int ret;
>> +
>> +	ret = i3c_device_getstatus(dev_to_i3cdev(dev), &status);
> 
> [Severity: Medium]
> Can reading this attribute during system shutdown or kexec still send a
> GETSTATUS CCC to a shut-down controller?
> 
> device_shutdown() runs i3c_master_shutdown() and then the parent controller's
> shutdown callback without removing target sysfs attributes.  Unlike
> i3c_set_hotjoin() and i3c_master_do_daa_ext(), i3c_dev_getstatus_locked()
> does not check master->shutting_down under the bus lock.
> 
> A userspace reader polling status during shutdown can therefore submit a live
> transfer after interrupts are disabled (as in dw_i3c_shutdown()) or PCI bus
> mastering is cleared.  Checking master->shutting_down in
> i3c_dev_getstatus_locked() and returning -ENODEV would prevent that.
> 

Yes, it can be read while the controller is shutting down, or
even after it has been shut down. But that is not specific to this
attribute: any transfer can be attempted in that window, e.g. userspace
can trigger i3c_device_do_xfers() through a target driver's interface.

The worst case is that the read returns an error, possibly delayed by
the controller's transfer timeout. The error is a valid result, since a
target cannot be expected to be reachable while its controller is not
operational.

While the transfer is pending the bus lock is held for read, so
operations needing the write lock (e.g. DAA) have to wait. DAA is
already refused once master->shutting_down is set, so nothing useful is
being blocked.

Given the above, I don't think such check is justified. If it is wanted
anyway, it should be considered for all CCCs and private transfers 
rather than for this attribute alone.

>> +	if (ret)
>> +		return ret;
>> +
>> +	return sysfs_emit(buf, "0x%04x\n", status);
>> +}
>> +static DEVICE_ATTR_RO(status);
> 
> [Severity: High]
> Should this attribute use DEVICE_ATTR_ADMIN_RO(status) instead of
> DEVICE_ATTR_RO(status)?
> 
> Unlike the other cached attributes in i3c_device_attrs[], reading status
> issues a live GETSTATUS CCC.  Per the MIPI I3C spec, GETSTATUS clears the
> target's latched Protocol Error bit (I3C_CCC_STATUS_PROTOCOL_ERROR), so an
> unprivileged user or sysfs walker can clear error state behind bound drivers.
> 
> Unprivileged reads also wake runtime-suspended controllers via
> i3c_bus_rpm_get() and hold bus->lock across retried transfers (and take the
> exclusive parent bus maintenance lock in i3c_hub_send_ccc_cmd() for
> hub-attached targets).
> 
> Documentation/ABI/testing/sysfs-bus-i3c should also note that reading status
> clears the target's latched Protocol Error bit.
> 

I missed that GETSTATUS clears the Protocol Error bit, so this concern
is valid. Restricting the attribute to root narrows who can trigger
that, but a read by root still clears the bit. I will elaborate on
this in my reply to Greg's question.

