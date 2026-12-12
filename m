Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088052;
	b=Rdutx0CO/9+tuerHvdzqN6EKoQmrp+CCvwCJIPiQD+dB2aIJCsS/MBW+xX5Y3HcIdLki
	 URAxQO3rD6nWW9UmFAIWVpeCbQiXQKpxe+q4otuM9pUIBmGirywwOKzu8y8CRArX/6QVd
	 sy/9MabdYpAPrmo2BBsVSkaqzIHGdWLKSThpvDD473mZd/1rT21pZOG9DCS7UgcnbnYh1
	 G4wLj8vgCKPz0i7jh+t64TCfmttVJKcMIMYZI7L3HJq6I7Pr4VuQrP2E0SzrTxZQgdCVJ
	 B4zbXtIpt7rCXqlfzt6g3W7st4ocbWf+1Ge30VPILbSG8nzYqAPNtIizjXFPsiUE9OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
	b=Idci1t49ON/TSHIiyauBQKhXlaCFYwAb7AumjMjvAnEKTcHqhl4HqFzje8tgyeobYqoq
	 cZw0RtkEEorait2AnFHfb927miqdKoxHHmVSI/75EuX+uWCb/8E6I+LeiSniil39uTNvx
	 i2YJbT4MKCJxcTQlcfvZUQzn1rF0WQb1/Jcp0rBG0Fed0DgBREI4THZ+YZ52n6n2N3hAc
	 xUv8EIZ3SS/mXrHMOSfqGtcdyr7s1psd6Da8qhRVDigFdmZImIbfWVo2tQNcSWFjEebKp
	 gDq/UVDXMP5f7ZYWSWBCQ7U7Us5UJHka+6xYCzWFbzCLUxC8XqfpJZRj9jI33J652nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02s5XB3Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFC9606A325
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFC9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02s5XB3Q
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b335eeb340so18585287b3.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 07:07:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088051; cv=none;
        d=google.com; s=arc-20260327;
        b=akPsOqBTzNM0C6GU3pUX8diqIFW6VSRWZkUeZFBgwIAxR6dJedyZl8hdZBxF+RLXeN
         iRl15uJnPdjFmNJyPzh4mbTMayXOvOmDVGz8+flvoVfn5fKj9yZXIbdDSfA7KKMnPnWP
         kSiK80ACKYLQgf5svkV5LMdFe7LSwRuyOFHqRorBnpM1j8ju2L/lqbUkyxQeqVkGLzFF
         dMxxUxCDLNHRvINDTgbcxoOVM7bhc/n0xMllbgcIGYg+J4u0RbO7xzuOHq0UrfsgdET4
         6ct+2nd0/8uXUU9jiJQL0WEBk/O6kYFQ7eWyZPs0/sTyC/XFvtxR4u8Um+mLGVRd2apB
         vQVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        fh=Y1NLQdVDIh7uFvEpAlErdwtQtiNUiUmHU8jMyMWGEsc=;
        b=mCsletYAUPm9xaw9LFECX58fjcB52xZtrgOFzPMPIQsIkWOW6sF2TDOozX8/IIrblv
         bsXRMa8QoEcEA9i5Y8fbRqdEKO5Nj75b2/jr8Vew2Dj2YSJh/9cUVBLR+arNkZQho0Lu
         3LT97PjvHjlg2w62Auv+LO6egkmvZPJnjQKus38NiRATU1fF7MnLum0+OnuM+XfDKSlW
         z3migbBCepL1cTibGrhn4CnzfnjNbMqRdE9w2Go9ew2G1ChyE5xpxfVinaUtHRv5yQ31
         BnuAv8Vu9ELQAEW/bHGEqvGuVwDdFHy+sYLtIKS25ZQtggCGIUlQ+PjtqXo/f4AzZHbv
         Dlyg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088051; x=1797692851; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        b=02s5XB3QZGowyTqbezH69VNJ3prwFOV19WVlFoz3BrZYLhWY5suZzLCKQ2yVnUEacx
         fgBPc1f3NFVBjUAeG7sGl9SpYvl4AuXJD0CfTZ/dOZQULv5qn2XAkaO3swKCk2PqJp6r
         N0jP8KGmftUP3ZKr91kNzj6+uBS2RLIMlbmhNeE3vlsuhBlbDeYbCujp1Mx4NwwjwpXO
         EdEx86IwqUskY4j1dSQuFOKnHVn9jTA5Q8Pq7Uzz4pgQ3pKmej6Pw6n7PQFIXXduM3Ok
         nu8zbH9NxQhC46rw9TghhJbq28MbLS9RoJ04kdzdT30lqG5SDS+XYrU2YcIdgOrMO6q0
         J63g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088051; x=1797692851;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        b=bDg7tpC8IY/FnvrdG/up3Vn6wan5WjVRMzsQoNoO8FHKCqz0FkOBc+PzDT4HK1HaFi
         R2yRvqukJQDZzh/6rzbwWFCJfYitWsiB03G9iKb0wpNyD3RGUTF0uBOkpYTYgrM4JuwR
         UxS3CE9KRicFwR6NwGj3fLkJLhv5eoOHr1UwY3dlgRM/Yl6xricPGf/JGH2etCRvDa12
         kqC3Ou3dqMuecpw4V/O9uVruOXWubaooHB9h4DBPCkO1+YeL4Bz95XayQKvQ4qeBj+mn
         3jgKTYdBkuAi9kLXBFizdPUWsBmap02QS3Laz2jJx9WbKyTVU1Ivji2YeABqP0xIngGv
         W3cQ==
X-Gm-Message-State: AB4q+uEzYs1UUBonfiYlHn1DF/gsL8OXFuYSnbYwaW2HKl7MWYCzddlQ
	5joXgZzJ/mQid9i0iLepYaO52VPRDHUb9RK2BhhUWLum9aGPlssjCwyiNEyHaTyatqic1qA6r+E
	0c/eVRCJKGfmW9QH6DF90s5RgyPy+Kj4=
X-Gm-Gg: AZFdTZeGyxmd5FIdXJS/6ToiDDoRFnyfjXOe9YPr6tXtOh6oVpqoO/no9H3HJlleUmI
	l92M0b7IEJf0WrFPHTQRTAzzvIth9vHY26bJweW3N7f7r1WKGu7yl20eP6UyocAj75zotTRkEeJ
	9pC3AAhhsQs4BIGXXncjS+FB3thDecGWW3AyFgl5O63mpbGSf26ibWN+Smvs+uh1GLMqEbVmCCd
	fA7aPnySFTJdybewUhhdvYVTMsXI+tYYZe3IuZ4i8bWL+q9w/8+YVMZFmlOcbkC5siWE9FM3s5G
	Yye8S5/QakNn/WOfPw8MRNrDrr4UjO2y5wOQg11SFHJmsfm69hFhkuaQTwKEV1w1SF3JpkHvLjm
	ipeUyDtYBwLwHZYH5sxTixSD3yLwjk3vvQTH1WSgDcdnqJITYWHmdso5eIPmItmnWGpNR
X-Received: by 2002:a05:690c:ec3:b0:8b4:d26a:aa7f with SMTP id
 00721157ae682-8b777608818mr2982477b3.34.1797088051327; Sat, 12 Dec 2026
 07:07:31 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-3-83c7d4e04dba@gmail.com> <sashiko-outbox-259186@kernel.org>
 <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
In-Reply-To: <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:07:19 +0100
X-Gm-Features: Aa3M54rIj4zFJaNMp-Dv8mMsayzBuPICdOT8Z20oxwN8FmSYsauwJUi46mJG0S4
Message-ID: <CALcvxfFihKH=JQoeqvJ_0ZS=dqhps-jNngf6KVy3SdhaBqMhMQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 7:09 PM Guenter Roeck <linux@roeck-us.net> wrote:
> Good point, but it seems to me that should be handled in the regulator
> driver since suspend/resume which sets / clears the bit is implemented
> there.

Agreed. v3 clears the SHUTDOWN bit in the probe function of the
regulator driver. The hwmon driver stays as it is.

Warm regards,

Michiel
