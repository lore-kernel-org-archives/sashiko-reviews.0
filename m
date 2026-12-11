Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952779;
	b=PnL6NeLujawSfv022oGrYonLquVYm6oakq0NpuS48NXKmB3x0NEeJhnTYlooNFvhn936
	 Dqmr4rheS6n1jTUZ+UO0LQfsEAWcRYfVRqut0oUuHJCORPIUHZGlmNj2k/8teVphCI8I1
	 q2HC3bFnwgolAOi9YW4Yl8vj7lYPEW5eS9KbRX68VkLozzuAQ5d3AVP6Z8ODnPDaTNu9t
	 vMQ9kxWpYTk5oVdxJp7tzQw+tuXh7uiGXEpgHfxpO3nlNpFask4fmxe7JMvoqcHwtd+ns
	 pR+EMAeW5GkVYav0z/s8+yDcuSTWcxb7EUujlNuJYr8PZRKfucwXpIhuL0UauT7a10A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952779;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nrQeS44SBWQHT8hahWD5HhXdOiX5NCqv8znSzS+JcWc=;
	b=GNJP25EnNLfUW8wyuy+DVfjT659F52J2HKRTmRwfxp2kfJNe3UPAgtMbHqCStIH1+mev
	 a7vdY1VB4vH4vCLwa+oC5trBNsgZJZ4w/IUxqdowV+dCNENBCO48A+8IpeuvMJ3wuNFAU
	 z4ZYRD6w2TOPrDltqsGn0UzUWNh78zDQb9nNEwVf4vlRpxdsH/YXD8N6WegUSlxlrvnsM
	 obe7y56DeN3qkbV+zPBKkACRYgeNmSAmtoOBbE0Z6g0zEN17sbHx9Ko0rDIpBefdc0b9k
	 kgnr7F2HE7aF+l7kv8mIEx8fjiVANutypQaWZZhzDXIG7RZDfUr1eW2Y1/oECZEjG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kSVrBgQq;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0DE606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 01:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kSVrBgQq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=nrQeS44SBWQHT8hahWD5HhXdOiX5NCqv8znSzS+JcWc=;
	b=kSVrBgQqVjmy/+k9gFkripcfl+vHKnbemFfrV/ECAa3daXs/4gJvLEOaefgnF5
	ZrYczGE7u+9VxjicrELErhIuiW6k0QWpQ+Tzi6BpvQIIZURLvDY32CfKtdTh43Aa
	rOppBC+I7wyb6WTbVhGedcMh9Eh5byZ5PoA2+utc907Lk=
Message-ID: <f395fb80-f1bd-4bb5-8eb5-9e9183e09df6@163.com>
Date: Fri, 11 Dec 2026 09:32:40 +0800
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
Subject: Re: [PATCH 1/2] PCI: meson: Remove dangerous MPS configuration
To: Niklas Cassel <cassel@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
References: <20261210021300.1804221-1-18255117159@163.com>
 <20261210021300.1804221-2-18255117159@163.com>
 <sashiko-outbox-259987@kernel.org>
 <40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com> <axq_zfAGb2nrKQ-4@ryzen>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <axq_zfAGb2nrKQ-4@ryzen>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wCX3zm4UhtrcIFkOA--.60097S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy8Xr45ZryruF1kXr4fXwb_yoW8Cr4rpr
	Waya18tFsrWF1ftF4kAw1FgFyrt3sxCFWYqw15GryUZ3W5Ar1xJr4S9w4fW34DWa92ka42
	qFZ8Cw1Fgr1vvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zK9a9hUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xpkCGsbUrp24AAA3T



On 12/10/26 23:05, Niklas Cassel wrote:
> Hello Hans,
> 
> On Thu, Dec 10, 2026 at 10:31:16AM +0800, Hans Zhang wrote:
>> Hi,
>>
>> This is a false positive.  The Root Port MPS increase referenced by the
>> commit message is provided by the prerequisite commit:
>>
>> 07558df913a0 ("PCI: Configure Root Port MPS after scanning its hierarchy")
>>
>> That commit (already in pci/mps) adds pcie_bus_configure_default_mps()
>> and calls it from pcie_bus_configure_settings() for PCIE_BUS_DEFAULT.
>> pcie_bus_configure_default_mps() walks the hierarchy with
>> pcie_find_smpss() to find the largest MPS supported by all devices, then
>> pcie_set_hierarchy_mps() raises the Root Port and every device below it
>> to that value.  So removing meson_set_max_payload() does not leave the
>> Root Port at its 128-byte reset default.
>>
>> pcie_bus_configure_set() returning early for PCIE_BUS_DEFAULT is
>> irrelevant: with the above commit, PCIE_BUS_DEFAULT is handled by
>> pcie_bus_configure_default_mps() before pcie_bus_configure_set() is ever
>> reached.
> 
> Just some friendly advice on how you can avoid this in the future.
> 
> Sashiko will by default apply your series based on the base-commit in your
> cover letter.
> 
> In your case we can see that:
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> 
> This seems to be a recent commit in Linus's tree.
> 
> So, if you had simply based your series on the pci/mps branch rather
> than Linus's tree, then I'm quite sure that you would not have seen
> this (false positive) warning from Sashiko.

Hello Niklas,


I have already replied, and Bjorn has seen it and applied it to the 
enumeration branch. Thank you.

https://lore.kernel.org/linux-pci/40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com/


Best regards,
Hans


> 
> 
> Kind regards,
> Niklas

