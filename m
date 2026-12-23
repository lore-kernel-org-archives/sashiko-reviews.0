Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021421;
	b=AbBoEklFmLHf70cO8GiAmkywWyOyqpIXiPC2Gydks45tonOnm90gd+vzEZP/mECeu08h
	 ugjn5m/R48uon2vuBeSGM2YrZSBrQU0NIDXSmktk3Qtt2yHd8BF/aahNQg0fe9VNlzuuF
	 agfK7yBlVKYANtsqKd7jfAo0SVu7fpRrEhKbID4N/hx0dZmcBj3oEiNe5qtAt52fCFTlb
	 sJuJA9OVM70P7v1ap4UfnVsZQmiewZmzt8DnNOZ9uXNQNOfXp3ynnK0A+VrVP8eL34Ja9
	 WdZYMHJEB++t1EZ4hdw9BTQbUWkR25Zxrc39kikrtnr8li9wmbev73HCV4lThKNvFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xkHDx0E347jAUNPPqW3zeXeY4zy8/ZvtDVWj1wyUvHw=;
	b=tWxXCm4MSQXaPfgwZoRf2Gwt66RuMCuy/QPDpm10ghsS0yXI4FPCVWPG6komIQE4/KXo
	 +7fhjxIiiy3SPPndkx3uoZwqxUHxWfB6ERx67psLLGR6k71mzGycll+f5FA2M8ZHNNeyw
	 AxZWTUiJV6yUwu+LL6k9Ra1XX78tJzfw6rzLnYmOTdGaJvvKBHmkRyI5TbWDsl+EgiLW7
	 Zb4P9XYeTd5jb+KD3C5utsmKxa4Mu+xcInkP20Kqnl1LhBN+42jckBBYpLkwDV4jxSC7u
	 OP3JlyIhVs28ZzLsImyuHRcBtO6X7po88GZhhZZ9/dSTmXIMjY+1QAhEs6YVISyD2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwzlILgd;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7547F606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7547F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwzlILgd
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243be03094so13942706d6.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 02:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021420; x=1798626220; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkHDx0E347jAUNPPqW3zeXeY4zy8/ZvtDVWj1wyUvHw=;
        b=VwzlILgdhecjALRmVQdp8E3Xs6fZHLefBMkAuIsMkRJXemgiXO4QDWgKlaGYRSANze
         nLqpUQPgZ+W8C7POI97tYAg1F7hTwCkjqbOmtHe10mhqrtaRfsvyY9+h1uWRtxJrRCN6
         ihweXOTcN87LhVOLLTKNt954hMazj2sKCLRjtPzd0Ookr8QtWTtVdHj+ypKGPN0La8Op
         6SICIoydT0X6kklCKFt9kvwdwC5AoUdPLLSTZfBuB20i3vTYcT8pNTnSSlAm1XqxQFbW
         YEPfPPwHeBvQmT/UorqQ6lItpwnflMCAqwwHP/rgf3kVQCwap3lAI5J1JNctUs6iI4Bm
         PW0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021420; x=1798626220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkHDx0E347jAUNPPqW3zeXeY4zy8/ZvtDVWj1wyUvHw=;
        b=2LE+0WiOMaTiqyhvJD9HvjSqs/YS1YMeAq4MFnIcyqNFY/GZoWg8/aXrbVud0DxnV2
         9zSGRpe2xVd+b3zai+WRwCCK0xlyy1ab4UH5z+PToAM/sdDbok69aNomRY3ZHeTTvmLz
         MuSqfra7r/YAfCKnf+U0wvG8A/fP7DuMZPh0e08vB9IIWXaeZxdvkjvycJQ9IQ7FMVOz
         BBm+uT3KilcSm92/kPpH42AtZUSlVrPmNNvcUnFNUpovlhkHoL2VAHni7rbVEtCXUjHf
         qe8ozvtDBR7DwzFwkUMhzhJQu8EY1eFjpG7Bb4V3vgTAcG3S4Y402HuoK3Q8oJJB4uk/
         47Dw==
X-Gm-Message-State: AB4q+uGoQqsF5AtY6ccIKJoAsEQpDypNroROZclgBOkLr47fGg2Sn2+l
	mm11/hYCjggRuSW/9RAfzbEJ/RB+HaXwTSwJ5rabA3wGGOuaPbqB9eVVvkwSV3fi
X-Gm-Gg: AZFdTZdm0Uft0gJ2F+eQ9xgORE9St2FgSjVcJvYiMolR9nmHtim9zs4tTUyLY8knVN8
	X8gANUR7LtsFXkrr08C/ZvIO3WAHT0fOA4Y5EWtwl/fwV3D1VA0cDsOn8GVmvQebKBUzshzh8yd
	GPi2g8p/eFii+OQ5UKqqvB5WNkLjiYCU1jNh3aIbWAeWBAcgaXZOrtkeWcv7VqcXjQDnfnUOufF
	jZ493d7IyYDPm3ZwFz6NW4WD4dZKKoJMx4Hg7dtT1qzLxZEVvnUb+CiNuYFl2hfNgmZE9hwWSsx
	2cCorCDK27P7+7Gt3om7Y3L9ScGpKFMlHj90AdtOOA9ZDUaGsx5Ot/RMmHIjRnhNu3S5mpRLxCv
	ncI2N8fHGs7yBAWU55wwj5MtNsaHReVT8oSJB9E9Ak/hfYTHvj+13DWxJJ4e5BVzTc+YsNiR8dy
	ekEne2IQ+n3VAZ8gCUS4mXBZY7qzja/JfRXEDZ2suq4/EveJxtcrpPm7bSaKNRS7/NVtENYvXmt
	84WdBAgKE6BiNcOR7FASbT9+goZbXl5TsIzgC6QH7L8rE0wVlmsW31hVuyvCBCpmGFervQt4pEw
	btuV9KJ+68zWx4xcqsx19g/lUbuGPNq3OpL3EjEOU0lJkdmiC7iJWoxuVCSNVYdahVUIb9jrr0D
	ra1uwd4SdgP0OjCKlR+tseCF2/akuqwcDrbw5+iyAOxIMEZn1UPO7WUe4UY/bVCsVL2nx48cubw
	==
X-Received: by 2002:a05:6214:5707:b0:924:9d15:9cc4 with SMTP id 6a1803df08f44-9249fc688c7mr96099716d6.13.1798021420363;
        Wed, 23 Dec 2026 02:23:40 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm96746916d6.39.2026.12.23.02.23.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:23:40 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3 emptied
Date: Wed, 23 Dec 2026 05:23:37 -0500
Message-ID: <20261223102337.3830943-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-285738@kernel.org>
References: <sashiko-outbox-285738@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Does the Fixes tag point to the right commit?

Yes, it does. The failing check in ntfs_mapping_pairs_decompress() is
older than both commits. Before 495e90fa3348, the extend path in attrib.c
did not decode the mapping pairs of an attribute without clusters:

	if (!rl && !allocated_size)
		goto first_alloc;

495e90fa3348 removed this shortcut, so writing to such a file has failed
since then. 11ccc9107dc4 did not change the check. This is from reading
the code, I did not build the old commits.
